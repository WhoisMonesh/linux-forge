# Automation Backup Script: atlas.sh

Automated health/ops job **`Automation Backup Script: atlas.sh`** is failing during execution in the `scripting-automation` environment. A full configuration file is already staged at **`/opt/scripts/backup/atlas.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/scripts/backup/atlas.sh` and remediate the misconfigured/drifted setting so that it enforces **`tar -czf /var/backups/atlas.tar.gz /etc`**.
- Ensure `/opt/scripts/backup/atlas.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
