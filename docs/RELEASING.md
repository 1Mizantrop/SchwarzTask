# Release procedure

1. Review the source and replace the root SchwarzTask_Source.zip with the current version's source archive. Never include private keys or personal macros.
2. Run the manual Windows preview build workflow and test the output on Windows.
3. Sign the reviewed executable on the developer's Windows PC with the existing certificate as described in SIGNING.md. Never publish unsigned builds as stable.
4. Publish SchwarzTask.exe, release-manifest.json and release-manifest.sig together, under the matching vX.Y.Z release tag. Never modify the signed executable or manifest after signing.
5. v1.6.1 users must manually install v1.6.2 once. From v1.6.2 onward the preview updater is designed to verify newer stable manifests and executable hashes, download on consent, and launch the staged version on a second consent.
6. Test a complete upgrade between two signed versions, invalid signature/hash rejection, network failure, unsaved macros, declined launch and preservation of the previous executable before claiming production readiness.

The new EXE is staged in a unique folder under the local SchwarzTask updates folder. Existing binaries and settings are not overwritten. Reopen the new file or create a new shortcut for subsequent use. Manual rollback: reopen the previous EXE. No automatic in-place replacement or health-check rollback. Back up local macro data before testing; never publish it.

Distribute exclusively through GitHub Releases.
