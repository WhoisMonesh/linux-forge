# Write Crontab Inventory Script

Automated health/ops job **`Write Crontab Inventory Script`** is failing during execution in the `devops-sre` environment. A full configuration file is already staged at **`/usr/local/bin/cron-audit.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/cron-audit.sh` and remediate the misconfigured/drifted setting so that it enforces **`crontab -l`**.
- Ensure `/usr/local/bin/cron-audit.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
