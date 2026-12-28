# Restic Backup Script: img (restic)

Automated health/ops job **`Restic Backup Script: img (restic)`** is failing during execution in the `storage-backup-dr` environment. A full configuration file is already staged at **`/usr/local/bin/restic-img.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/restic-img.sh` and remediate the misconfigured/drifted setting so that it enforces **`restic backup /srv/img`**.
- Ensure `/usr/local/bin/restic-img.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
