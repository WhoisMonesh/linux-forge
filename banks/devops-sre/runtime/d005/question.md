# Write Systemd Service Watchdog Script

Automated health/ops job **`Write Systemd Service Watchdog Script`** is failing during execution in the `devops-sre` environment. A full configuration file is already staged at **`/usr/local/bin/svc-watch.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/svc-watch.sh` and remediate the misconfigured/drifted setting so that it enforces **`systemctl is-active`**.
- Ensure `/usr/local/bin/svc-watch.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
