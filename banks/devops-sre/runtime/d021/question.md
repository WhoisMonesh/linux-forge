# Write LVM Volume Health Script

Automated health/ops job **`Write LVM Volume Health Script`** is failing during execution in the `devops-sre` environment. A full configuration file is already staged at **`/usr/local/bin/lvm-check.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/lvm-check.sh` and remediate the misconfigured/drifted setting so that it enforces **`lvs`**.
- Ensure `/usr/local/bin/lvm-check.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
