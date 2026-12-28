# Restic Backup Script: boot (restic)

Automated health/ops job **`Restic Backup Script: boot (restic)`** is failing during execution in the `storage-backup-dr` environment. A full configuration file is already staged at **`/usr/local/bin/restic-boot.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/restic-boot.sh` and remediate the misconfigured/drifted setting so that it enforces **`restic backup /srv/boot`**.
- Ensure `/usr/local/bin/restic-boot.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
