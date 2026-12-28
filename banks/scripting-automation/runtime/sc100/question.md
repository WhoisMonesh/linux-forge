# Automation Backup Script: kite.sh

Automated health/ops job **`Automation Backup Script: kite.sh`** is failing during execution in the `scripting-automation` environment. A full configuration file is already staged at **`/opt/scripts/backup/kite.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/scripts/backup/kite.sh` and remediate the misconfigured/drifted setting so that it enforces **`tar -czf /var/backups/kite.tar.gz /etc`**.
- Ensure `/opt/scripts/backup/kite.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
