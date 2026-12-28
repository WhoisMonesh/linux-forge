# Write Git Release Preflight Script

Automated health/ops job **`Write Git Release Preflight Script`** is failing during execution in the `devops-sre` environment. A full configuration file is already staged at **`/usr/local/bin/git-tag.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/git-tag.sh` and remediate the misconfigured/drifted setting so that it enforces **`git status`**.
- Ensure `/usr/local/bin/git-tag.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
