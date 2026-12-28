# Write Rollback Symlink Reader Script

Automated health/ops job **`Write Rollback Symlink Reader Script`** is failing during execution in the `devops-sre` environment. A full configuration file is already staged at **`/usr/local/bin/rollback-link.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/rollback-link.sh` and remediate the misconfigured/drifted setting so that it enforces **`readlink`**.
- Ensure `/usr/local/bin/rollback-link.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
