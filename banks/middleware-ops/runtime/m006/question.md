# Nginx Reverse Proxy for shipping-api

Traffic monitoring reported degraded or misrouted responses for **`Nginx Reverse Proxy for shipping-api`**. A full configuration file is already staged at **`/etc/nginx/sites-available/shipping-api.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/nginx/sites-available/shipping-api.conf` and remediate the misconfigured/drifted setting so that it enforces **`127.0.0.1:8105`**.
- Enable the config by linking `/etc/nginx/sites-enabled/shipping-api.conf` to `/etc/nginx/sites-available/shipping-api.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
