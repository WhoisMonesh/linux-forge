# Nginx Reverse Proxy for reports-api

Traffic monitoring reported degraded or misrouted responses for **`Nginx Reverse Proxy for reports-api`**. A full configuration file is already staged at **`/etc/nginx/sites-available/reports-api.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/nginx/sites-available/reports-api.conf` and remediate the misconfigured/drifted setting so that it enforces **`127.0.0.1:8114`**.
- Enable the config by linking `/etc/nginx/sites-enabled/reports-api.conf` to `/etc/nginx/sites-available/reports-api.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
