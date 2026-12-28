# Write Firewall Snapshot Script

Automated health/ops job **`Write Firewall Snapshot Script`** is failing during execution in the `devops-sre` environment. A full configuration file is already staged at **`/usr/local/bin/ufw-dump.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/ufw-dump.sh` and remediate the misconfigured/drifted setting so that it enforces **`ufw status`**.
- Ensure `/usr/local/bin/ufw-dump.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
