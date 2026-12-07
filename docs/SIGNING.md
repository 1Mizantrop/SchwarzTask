# Local release signing (Windows)

This is a developer-only signing tool, not an automatic updater. Run only on your trusted Windows PC, not in GitHub Actions. Review the script first. Never commit or share a PFX, private key, or password.

## One-time setup

Open Windows PowerShell in the checked-out repository and run:

```powershell
.\tools\release-signing.ps1 -Initialize -OutputDirectory "$HOME\SchwarzTask-PublicKey"
```

Use a new directory outside the repository. The script creates a self-signed RSA 3072 code-signing certificate in CurrentUser\My and exports only its public certificate. Save its thumbprint. Back up the certificate and private key via Windows Certificate Manager (certmgr.msc) to a password-protected PFX stored offline. Never upload the PFX to GitHub. Do not add the self-signed certificate to Trusted Root Certification Authorities.

## Signing a tested release

```powershell
.\tools\release-signing.ps1 -Sign -Thumbprint YOUR_CERTIFICATE_THUMBPRINT -Executable "C:\path\SchwarzTask_Preview.exe" -Version 1.6.0 -OutputDirectory "$HOME\SchwarzTask-Release-1.6.0"
```

The output contains the signed executable, exact-byte JSON manifest and detached binary RSA/SHA-256 signature. The manifest hashes the final signed executable. The script checks the manifest signature locally. Review the executable on Windows before manually publishing it. The free certificate does not establish public Windows trust and may cause SmartScreen warnings. No timestamp authority is configured.

## Trust boundary

The next client must pin the initial public certificate/key in its own trusted build, validate the detached manifest signature before parsing, reject non-increasing versions, and verify the exact file length and SHA-256. Never trust a replacement public key downloaded from a release. Do not enable automatic installation until these checks and Windows tests pass. The existing v1.6 client only checks for releases and opens the release page.

If the signing key is lost or compromised, stop publishing and distribute a separately authenticated replacement client/key. Do not silently rotate the key.

Status: scripts prepared and reviewed, not executed on Windows in this environment.
