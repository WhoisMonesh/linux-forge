# Automation Backup Script: epsilon.sh

Automated health/ops job **`Automation Backup Script: epsilon.sh`** is failing during execution in the `scripting-automation` environment. A full configuration file is already staged at **`/opt/scripts/backup/epsilon.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/scripts/backup/epsilon.sh` and remediate the misconfigured/drifted setting so that it enforces **`tar -czf /var/backups/epsilon.tar.gz /etc`**.
- Ensure `/opt/scripts/backup/epsilon.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
