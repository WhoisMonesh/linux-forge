# Write Strict Bash Env Guard Script

Automated health/ops job **`Write Strict Bash Env Guard Script`** is failing during execution in the `devops-sre` environment. A full configuration file is already staged at **`/usr/local/bin/env-guard.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/env-guard.sh` and remediate the misconfigured/drifted setting so that it enforces **`set -euo pipefail`**.
- Ensure `/usr/local/bin/env-guard.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
