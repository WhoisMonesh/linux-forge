# Restic Backup Script: chat (restic)

Automated health/ops job **`Restic Backup Script: chat (restic)`** is failing during execution in the `storage-backup-dr` environment. A full configuration file is already staged at **`/usr/local/bin/restic-chat.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/restic-chat.sh` and remediate the misconfigured/drifted setting so that it enforces **`restic backup /srv/chat`**.
- Ensure `/usr/local/bin/restic-chat.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
