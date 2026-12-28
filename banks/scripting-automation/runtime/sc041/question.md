# Automation Healthcheck Script: lantern.sh

Automated health/ops job **`Automation Healthcheck Script: lantern.sh`** is failing during execution in the `scripting-automation` environment. A full configuration file is already staged at **`/opt/scripts/healthcheck/lantern.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/scripts/healthcheck/lantern.sh` and remediate the misconfigured/drifted setting so that it enforces **`curl -sf http://localhost/healthz`**.
- Ensure `/opt/scripts/healthcheck/lantern.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
