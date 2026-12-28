# Write /etc Tarball Backup Script

Automated health/ops job **`Write /etc Tarball Backup Script`** is failing during execution in the `devops-sre` environment. A full configuration file is already staged at **`/usr/local/bin/backup-etc.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/backup-etc.sh` and remediate the misconfigured/drifted setting so that it enforces **`tar -czf`**.
- Ensure `/usr/local/bin/backup-etc.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
