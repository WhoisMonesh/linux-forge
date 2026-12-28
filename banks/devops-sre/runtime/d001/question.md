# Write Disk Space Alert Script

Automated health/ops job **`Write Disk Space Alert Script`** is failing during execution in the `devops-sre` environment. A full configuration file is already staged at **`/usr/local/bin/disk-alert.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/disk-alert.sh` and remediate the misconfigured/drifted setting so that it enforces **`df -h`**.
- Ensure `/usr/local/bin/disk-alert.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
