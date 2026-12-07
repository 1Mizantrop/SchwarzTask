# Security

SchwarzTask records input only after explicit user action. Do not record passwords, payment details, or other sensitive data. Do not publish personal macros, logs, credentials, or private signing keys.

Report suspected security issues privately using the repository's Security tab if private reporting is enabled. Do not post sensitive recordings in public issues.

## Updates
The v1.6 preview optionally checks the official GitHub Releases API for a newer stable version. It does not install or execute downloaded code. A production updater must verify a signed manifest using a persistent pinned public key, verify the exact executable hash, reject downgrades, and require user confirmation. A new self-signed certificate per build is not an adequate trust anchor.

Only publish reviewed and Windows-tested binaries. Keep the private signing key outside this repository.
