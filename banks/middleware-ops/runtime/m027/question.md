# Nginx Reverse Proxy for oauth-proxy

Traffic monitoring reported degraded or misrouted responses for **`Nginx Reverse Proxy for oauth-proxy`**. A full configuration file is already staged at **`/etc/nginx/sites-available/oauth-proxy.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/nginx/sites-available/oauth-proxy.conf` and remediate the misconfigured/drifted setting so that it enforces **`127.0.0.1:8126`**.
- Enable the config by linking `/etc/nginx/sites-enabled/oauth-proxy.conf` to `/etc/nginx/sites-available/oauth-proxy.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
