# Automation Logscan Script: oasis.sh

Automated health/ops job **`Automation Logscan Script: oasis.sh`** is failing during execution in the `scripting-automation` environment. A full configuration file is already staged at **`/opt/scripts/logscan/oasis.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/scripts/logscan/oasis.sh` and remediate the misconfigured/drifted setting so that it enforces **`grep -i error /var/log/syslog`**.
- Ensure `/opt/scripts/logscan/oasis.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
