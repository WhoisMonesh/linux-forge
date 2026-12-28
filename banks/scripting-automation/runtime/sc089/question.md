# Automation Backup Script: frost.sh

Automated health/ops job **`Automation Backup Script: frost.sh`** is failing during execution in the `scripting-automation` environment. A full configuration file is already staged at **`/opt/scripts/backup/frost.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/scripts/backup/frost.sh` and remediate the misconfigured/drifted setting so that it enforces **`tar -czf /var/backups/frost.tar.gz /etc`**.
- Ensure `/opt/scripts/backup/frost.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
