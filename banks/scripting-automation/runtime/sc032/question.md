# Automation Healthcheck Script: granite.sh

Automated health/ops job **`Automation Healthcheck Script: granite.sh`** is failing during execution in the `scripting-automation` environment. A full configuration file is already staged at **`/opt/scripts/healthcheck/granite.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/scripts/healthcheck/granite.sh` and remediate the misconfigured/drifted setting so that it enforces **`curl -sf http://localhost/healthz`**.
- Ensure `/opt/scripts/healthcheck/granite.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
