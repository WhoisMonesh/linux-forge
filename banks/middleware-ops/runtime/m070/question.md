# Configure Nginx Real-IP Header

Traffic monitoring reported degraded or misrouted responses for **`Configure Nginx Real-IP Header`**. A full configuration file is already staged at **`/etc/nginx/conf.d/realip.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/nginx/conf.d/realip.conf` and remediate the misconfigured/drifted setting so that it enforces **`real_ip_header X-Forwarded-For;`**.
- Preserve the rest of the existing file structure and verify the change before grading.
