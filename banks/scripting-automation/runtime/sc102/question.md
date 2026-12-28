# Automation Backup Script: lattice.sh

Automated health/ops job **`Automation Backup Script: lattice.sh`** is failing during execution in the `scripting-automation` environment. A full configuration file is already staged at **`/opt/scripts/backup/lattice.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/scripts/backup/lattice.sh` and remediate the misconfigured/drifted setting so that it enforces **`tar -czf /var/backups/lattice.tar.gz /etc`**.
- Ensure `/opt/scripts/backup/lattice.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
