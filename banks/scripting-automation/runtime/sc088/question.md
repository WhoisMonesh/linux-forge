# Automation Backup Script: forge.sh

Automated health/ops job **`Automation Backup Script: forge.sh`** is failing during execution in the `scripting-automation` environment. A full configuration file is already staged at **`/opt/scripts/backup/forge.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/scripts/backup/forge.sh` and remediate the misconfigured/drifted setting so that it enforces **`tar -czf /var/backups/forge.tar.gz /etc`**.
- Ensure `/opt/scripts/backup/forge.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
