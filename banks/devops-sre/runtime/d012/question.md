# Write HTTP Health Endpoint Probe

Automated health/ops job **`Write HTTP Health Endpoint Probe`** is failing during execution in the `devops-sre` environment. A full configuration file is already staged at **`/usr/local/bin/http-probe.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/http-probe.sh` and remediate the misconfigured/drifted setting so that it enforces **`curl -sf`**.
- Ensure `/usr/local/bin/http-probe.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
