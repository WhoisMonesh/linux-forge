# Automation Healthcheck Script: oxide.sh

Automated health/ops job **`Automation Healthcheck Script: oxide.sh`** is failing during execution in the `scripting-automation` environment. A full configuration file is already staged at **`/opt/scripts/healthcheck/oxide.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/scripts/healthcheck/oxide.sh` and remediate the misconfigured/drifted setting so that it enforces **`curl -sf http://localhost/healthz`**.
- Ensure `/opt/scripts/healthcheck/oxide.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
