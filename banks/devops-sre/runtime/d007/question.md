# Write SSH Failed Login Auditor

Automated health/ops job **`Write SSH Failed Login Auditor`** is failing during execution in the `devops-sre` environment. A full configuration file is already staged at **`/usr/local/bin/ssh-audit.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/ssh-audit.sh` and remediate the misconfigured/drifted setting so that it enforces **`Failed password`**.
- Ensure `/usr/local/bin/ssh-audit.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
