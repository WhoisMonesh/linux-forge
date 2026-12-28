# Write Container Status Check Script

Automated health/ops job **`Write Container Status Check Script`** is failing during execution in the `devops-sre` environment. A full configuration file is already staged at **`/usr/local/bin/docker-clean.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/docker-clean.sh` and remediate the misconfigured/drifted setting so that it enforces **`docker ps`**.
- Ensure `/usr/local/bin/docker-clean.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
