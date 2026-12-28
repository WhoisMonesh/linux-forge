# Nginx Reverse Proxy for config-api

Traffic monitoring reported degraded or misrouted responses for **`Nginx Reverse Proxy for config-api`**. A full configuration file is already staged at **`/etc/nginx/sites-available/config-api.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/nginx/sites-available/config-api.conf` and remediate the misconfigured/drifted setting so that it enforces **`127.0.0.1:8122`**.
- Enable the config by linking `/etc/nginx/sites-enabled/config-api.conf` to `/etc/nginx/sites-available/config-api.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
