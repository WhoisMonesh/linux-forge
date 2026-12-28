# Automation Healthcheck Script: cloud.sh

Automated health/ops job **`Automation Healthcheck Script: cloud.sh`** is failing during execution in the `scripting-automation` environment. A full configuration file is already staged at **`/opt/scripts/healthcheck/cloud.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/scripts/healthcheck/cloud.sh` and remediate the misconfigured/drifted setting so that it enforces **`curl -sf http://localhost/healthz`**.
- Ensure `/opt/scripts/healthcheck/cloud.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
