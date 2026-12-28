# Write Safe Nginx Reload Script

Automated health/ops job **`Write Safe Nginx Reload Script`** is failing during execution in the `devops-sre` environment. A full configuration file is already staged at **`/usr/local/bin/nginx-reload.sh`**.

**Requirements:**
- Inspect the existing configuration in `/usr/local/bin/nginx-reload.sh` and remediate the misconfigured/drifted setting so that it enforces **`nginx -t`**.
- Ensure `/usr/local/bin/nginx-reload.sh` has executable permissions (`chmod +x`).
- Preserve the rest of the existing file structure and verify the change before grading.
