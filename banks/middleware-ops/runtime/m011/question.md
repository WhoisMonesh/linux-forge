# Nginx Reverse Proxy for webhook-api

Traffic monitoring reported degraded or misrouted responses for **`Nginx Reverse Proxy for webhook-api`**. A full configuration file is already staged at **`/etc/nginx/sites-available/webhook-api.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/nginx/sites-available/webhook-api.conf` and remediate the misconfigured/drifted setting so that it enforces **`127.0.0.1:8110`**.
- Enable the config by linking `/etc/nginx/sites-enabled/webhook-api.conf` to `/etc/nginx/sites-available/webhook-api.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
