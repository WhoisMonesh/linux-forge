# Write Mountpoint Audit Script

Automated health/ops job **`Write Mountpoint Audit Script`** is failing during execution in the `devops-sre` environment. A full configuration file is already staged at **`/usr/local/bin/mount-check.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/mount-check.sh` and remediate the misconfigured/drifted setting so that it enforces **`findmnt`**.
- Ensure `/usr/local/bin/mount-check.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
