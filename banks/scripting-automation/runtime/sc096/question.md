# Automation Backup Script: iron.sh

Automated health/ops job **`Automation Backup Script: iron.sh`** is failing during execution in the `scripting-automation` environment. A full configuration file is already staged at **`/opt/scripts/backup/iron.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/scripts/backup/iron.sh` and remediate the misconfigured/drifted setting so that it enforces **`tar -czf /var/backups/iron.tar.gz /etc`**.
- Ensure `/opt/scripts/backup/iron.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
