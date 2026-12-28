# Write Secret File Permission Script

Automated health/ops job **`Write Secret File Permission Script`** is failing during execution in the `devops-sre` environment. A full configuration file is already staged at **`/usr/local/bin/secret-scan.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/secret-scan.sh` and remediate the misconfigured/drifted setting so that it enforces **`chmod 0600`**.
- Ensure `/usr/local/bin/secret-scan.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
