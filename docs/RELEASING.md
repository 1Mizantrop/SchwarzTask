# Release procedure

1. Upload `SchwarzTask_Source.zip` to the root of this repository. It contains the application source, icon and tests. Review it for secrets before committing.
2. Run the **Windows preview build** workflow manually from Actions. Download the artifact, verify its SHA-256 checksum, and test on Windows with non-sensitive sample macros.
3. Establish a persistent publisher signing key or trusted code-signing certificate. Do not commit private keys or publish unsigned builds as production releases.
4. Publish a reviewed binary and its checksum using GitHub Releases with a stable tag such as `v1.6.0`. Leave prerelease enabled for preview builds. The current v1.6 checker ignores prereleases and drafts.
5. The optional version check opens the official Releases page. Users must install manually. Full automatic replacement and rollback remain future work pending signed-manifest verification and Windows testing.

Data files are stored outside the executable; back up the local macro library before manual upgrades. Never upload the library to GitHub.
