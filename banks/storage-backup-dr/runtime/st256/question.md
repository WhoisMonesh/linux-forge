# Restic Backup Script: auto (restic)

Automated health/ops job **`Restic Backup Script: auto (restic)`** is failing during execution in the `storage-backup-dr` environment. A full configuration file is already staged at **`/usr/local/bin/restic-auto.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/restic-auto.sh` and remediate the misconfigured/drifted setting so that it enforces **`restic backup /srv/auto`**.
- Ensure `/usr/local/bin/restic-auto.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
