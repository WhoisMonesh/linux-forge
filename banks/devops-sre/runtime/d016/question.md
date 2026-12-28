# Write Installed Package Audit Script

Automated health/ops job **`Write Installed Package Audit Script`** is failing during execution in the `devops-sre` environment. A full configuration file is already staged at **`/usr/local/bin/pkg-audit.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/pkg-audit.sh` and remediate the misconfigured/drifted setting so that it enforces **`apt list`**.
- Ensure `/usr/local/bin/pkg-audit.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
