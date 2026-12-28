# Nginx Reverse Proxy for cdn-origin

Traffic monitoring reported degraded or misrouted responses for **`Nginx Reverse Proxy for cdn-origin`**. A full configuration file is already staged at **`/etc/nginx/sites-available/cdn-origin.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/nginx/sites-available/cdn-origin.conf` and remediate the misconfigured/drifted setting so that it enforces **`127.0.0.1:8127`**.
- Enable the config by linking `/etc/nginx/sites-enabled/cdn-origin.conf` to `/etc/nginx/sites-available/cdn-origin.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
