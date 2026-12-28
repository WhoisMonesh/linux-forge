# Automation Backup Script: ember.sh

Automated health/ops job **`Automation Backup Script: ember.sh`** is failing during execution in the `scripting-automation` environment. A full configuration file is already staged at **`/opt/scripts/backup/ember.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/scripts/backup/ember.sh` and remediate the misconfigured/drifted setting so that it enforces **`tar -czf /var/backups/ember.tar.gz /etc`**.
- Ensure `/opt/scripts/backup/ember.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
