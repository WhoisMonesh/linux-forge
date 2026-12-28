# Write Atomic Symlink Cutover Script

Automated health/ops job **`Write Atomic Symlink Cutover Script`** is failing during execution in the `devops-sre` environment. A full configuration file is already staged at **`/usr/local/bin/release-link.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/release-link.sh` and remediate the misconfigured/drifted setting so that it enforces **`ln -sfn`**.
- Ensure `/usr/local/bin/release-link.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
