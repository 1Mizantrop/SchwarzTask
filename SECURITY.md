# Security

SchwarzTask records input only after explicit user action. Do not record passwords, payment details, or other sensitive data. Never publish personal macros, logs, credentials or private signing keys.

Report security issues privately if private reporting is available.

## Updates

The v1.6.2 preview uses the owner's embedded RSA public key, validates signed manifests before trusting them, rejects non-increasing versions, limits download size and redirects, and checks the exact executable size and SHA-256 before staging and again before launch. Download and launch require separate explicit consent. Existing executables remain in place; rollback is manual. No elevation or silent installation. Windows trust checks remain applicable.

Only publish reviewed, locally signed and Windows-tested binaries. Keep private keys outside GitHub. Full Windows upgrade tests are still outstanding; the v1.6.2 preview is not a production release. The self-signed certificate does not establish public Windows publisher trust.
