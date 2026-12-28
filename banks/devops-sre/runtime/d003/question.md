# Write CPU Core Count Check Script

Automated health/ops job **`Write CPU Core Count Check Script`** is failing during execution in the `devops-sre` environment. A full configuration file is already staged at **`/usr/local/bin/cpu-check.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/cpu-check.sh` and remediate the misconfigured/drifted setting so that it enforces **`nproc`**.
- Ensure `/usr/local/bin/cpu-check.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
