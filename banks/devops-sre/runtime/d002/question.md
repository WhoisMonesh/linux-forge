# Write Memory Usage Report Script

Automated health/ops job **`Write Memory Usage Report Script`** is failing during execution in the `devops-sre` environment. A full configuration file is already staged at **`/usr/local/bin/mem-report.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/mem-report.sh` and remediate the misconfigured/drifted setting so that it enforces **`free -h`**.
- Ensure `/usr/local/bin/mem-report.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
