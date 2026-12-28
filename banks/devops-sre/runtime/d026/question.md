# Write Journal Error Collector Script

Automated health/ops job **`Write Journal Error Collector Script`** is failing during execution in the `devops-sre` environment. A full configuration file is already staged at **`/usr/local/bin/journal-err.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/journal-err.sh` and remediate the misconfigured/drifted setting so that it enforces **`journalctl`**.
- Ensure `/usr/local/bin/journal-err.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
