# Nginx Reverse Proxy for scheduler-api

Traffic monitoring reported degraded or misrouted responses for **`Nginx Reverse Proxy for scheduler-api`**. A full configuration file is already staged at **`/etc/nginx/sites-available/scheduler-api.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/nginx/sites-available/scheduler-api.conf` and remediate the misconfigured/drifted setting so that it enforces **`127.0.0.1:8118`**.
- Enable the config by linking `/etc/nginx/sites-enabled/scheduler-api.conf` to `/etc/nginx/sites-available/scheduler-api.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
