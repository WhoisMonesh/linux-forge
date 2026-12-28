# Write Network Address Dump Script

Automated health/ops job **`Write Network Address Dump Script`** is failing during execution in the `devops-sre` environment. A full configuration file is already staged at **`/usr/local/bin/ip-dump.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/ip-dump.sh` and remediate the misconfigured/drifted setting so that it enforces **`ip addr`**.
- Ensure `/usr/local/bin/ip-dump.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
