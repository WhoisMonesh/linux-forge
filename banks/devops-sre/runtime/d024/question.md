# Write Routing Table Dump Script

Automated health/ops job **`Write Routing Table Dump Script`** is failing during execution in the `devops-sre` environment. A full configuration file is already staged at **`/usr/local/bin/route-dump.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/route-dump.sh` and remediate the misconfigured/drifted setting so that it enforces **`ip route`**.
- Ensure `/usr/local/bin/route-dump.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
