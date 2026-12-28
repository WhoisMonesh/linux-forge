# Automation Backup Script: nova.sh

Automated health/ops job **`Automation Backup Script: nova.sh`** is failing during execution in the `scripting-automation` environment. A full configuration file is already staged at **`/opt/scripts/backup/nova.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/scripts/backup/nova.sh` and remediate the misconfigured/drifted setting so that it enforces **`tar -czf /var/backups/nova.tar.gz /etc`**.
- Ensure `/opt/scripts/backup/nova.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
