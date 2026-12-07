# Run on a trusted Windows PC as the current user. No elevation needed.
[CmdletBinding(DefaultParameterSetName='Init')]
param(
    [Parameter(Mandatory,ParameterSetName='Init')][switch]$Initialize,
    [Parameter(Mandatory,ParameterSetName='Sign')][switch]$Sign,
    [Parameter(Mandatory,ParameterSetName='Sign')][ValidatePattern('^[A-Fa-f0-9]{40}$')][string]$Thumbprint,
    [Parameter(Mandatory,ParameterSetName='Sign')][string]$Executable,
    [Parameter(Mandatory,ParameterSetName='Sign')][ValidatePattern('^(0|[1-9][0-9]{0,5})\.(0|[1-9][0-9]{0,5})\.(0|[1-9][0-9]{0,5})$')][string]$Version,
    [Parameter(Mandatory)][string]$OutputDirectory
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$destination = [IO.Path]::GetFullPath($OutputDirectory)
if (Test-Path -LiteralPath $destination) { throw 'Choose a new output directory outside the Git repository.' }
if ($Initialize) {
    $existing = @(Get-ChildItem Cert:\CurrentUser\My | Where-Object { $_.FriendlyName -eq 'SchwarzTask Release Signing' })
    if ($existing.Count -ne 0) { throw 'A SchwarzTask certificate already exists. Reuse it; do not generate a replacement.' }
    $cert = New-SelfSignedCertificate -Type CodeSigningCert -Subject 'CN=SchwarzTask' -FriendlyName 'SchwarzTask Release Signing' -CertStoreLocation 'Cert:\CurrentUser\My' -KeyAlgorithm RSA -KeyLength 3072 -HashAlgorithm SHA256 -KeyExportPolicy ExportableEncrypted -NotAfter (Get-Date).AddYears(5)
    New-Item -ItemType Directory -Path $destination | Out-Null
    $public = Join-Path $destination 'SchwarzTask-public.cer'
    Export-Certificate -Cert $cert -FilePath $public | Out-Null
    Write-Host "Certificate thumbprint: $($cert.Thumbprint)"
    Write-Host "Public certificate SHA256: $((Get-FileHash -LiteralPath $public -Algorithm SHA256).Hash)"
    Write-Host 'Private key stays in your Windows user certificate store. Back it up separately using an encrypted PFX.'
    return
}
$cert = Get-Item -LiteralPath "Cert:\CurrentUser\My\$Thumbprint"
if (!$cert.HasPrivateKey -or $cert.NotAfter -le (Get-Date) -or $cert.NotBefore -gt (Get-Date)) { throw 'Signing certificate unavailable or expired.' }
$source = Get-Item -LiteralPath $Executable
if ($source.PSIsContainer -or $source.Extension -ne '.exe') { throw 'Select a reviewed Windows EXE.' }
$rsa = [System.Security.Cryptography.X509Certificates.RSACertificateExtensions]::GetRSAPrivateKey($cert)
if ($null -eq $rsa) { throw 'RSA signing key is required.' }
try {
    if ($rsa.KeySize -lt 3072) { throw 'RSA 3072 or stronger required.' }
    New-Item -ItemType Directory -Path $destination | Out-Null
    $name = 'SchwarzTask.exe'
    $target = Join-Path $destination $name
    Copy-Item -LiteralPath $source.FullName -Destination $target
    $auth = Set-AuthenticodeSignature -LiteralPath $target -Certificate $cert -HashAlgorithm SHA256
    if ($null -eq $auth.SignerCertificate -or $auth.SignerCertificate.Thumbprint -ne $cert.Thumbprint -or $auth.Status -in @('HashMismatch','NotSigned','NotSupportedFileFormat','Incompatible')) { throw "Authenticode signing failed: $($auth.Status)" }
    $manifest = [ordered]@{
        schema = 1
        product = 'SchwarzTask'
        version = $Version
        channel = 'stable'
        asset = $name
        size = (Get-Item -LiteralPath $target).Length
        sha256 = (Get-FileHash -LiteralPath $target -Algorithm SHA256).Hash.ToLowerInvariant()
    }
    $bytes = [Text.UTF8Encoding]::new($false).GetBytes(($manifest | ConvertTo-Json -Compress))
    $sig = $rsa.SignData($bytes,[Security.Cryptography.HashAlgorithmName]::SHA256,[Security.Cryptography.RSASignaturePadding]::Pkcs1)
    $publicKey = [System.Security.Cryptography.X509Certificates.RSACertificateExtensions]::GetRSAPublicKey($cert)
    try {
        if (!$publicKey.VerifyData($bytes,$sig,[Security.Cryptography.HashAlgorithmName]::SHA256,[Security.Cryptography.RSASignaturePadding]::Pkcs1)) { throw 'Manifest signature self-check failed.' }
    } finally { $publicKey.Dispose() }
    [IO.File]::WriteAllBytes((Join-Path $destination 'release-manifest.json'),$bytes)
    [IO.File]::WriteAllBytes((Join-Path $destination 'release-manifest.sig'),$sig)
    Write-Host "Manifest signature self-check passed. Windows Authenticode trust status: $($auth.Status)"
    Write-Host 'Review and test all outputs before manually publishing. No upload or execution was performed.'
} finally { $rsa.Dispose() }
