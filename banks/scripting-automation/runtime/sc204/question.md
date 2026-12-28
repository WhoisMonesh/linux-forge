# Automation Audit Script: ember.sh

Automated health/ops job **`Automation Audit Script: ember.sh`** is failing during execution in the `scripting-automation` environment. A full configuration file is already staged at **`/opt/scripts/audit/ember.sh`**.

**Requirements:**
- Inspect the existing configuration in `/opt/scripts/audit/ember.sh` and remediate the misconfigured/drifted setting so that it enforces **`stat /etc/shadow`**.
- Ensure `/opt/scripts/audit/ember.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
