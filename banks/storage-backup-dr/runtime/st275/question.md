# Restic Backup Script: data (restic)

Automated health/ops job **`Restic Backup Script: data (restic)`** is failing during execution in the `storage-backup-dr` environment. A full configuration file is already staged at **`/usr/local/bin/restic-data.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/restic-data.sh` and remediate the misconfigured/drifted setting so that it enforces **`restic backup /srv/data`**.
- Ensure `/usr/local/bin/restic-data.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
