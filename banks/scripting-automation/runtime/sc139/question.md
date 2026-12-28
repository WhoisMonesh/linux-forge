# Automation Logscan Script: core.sh

Automated health/ops job **`Automation Logscan Script: core.sh`** is failing during execution in the `scripting-automation` environment. A full configuration file is already staged at **`/opt/scripts/logscan/core.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/scripts/logscan/core.sh` and remediate the misconfigured/drifted setting so that it enforces **`grep -i error /var/log/syslog`**.
- Ensure `/opt/scripts/logscan/core.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
