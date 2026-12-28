# Set Nginx Keepalive Timeout

Traffic monitoring reported degraded or misrouted responses for **`Set Nginx Keepalive Timeout`**. A full configuration file is already staged at **`/etc/nginx/conf.d/keepalive.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/nginx/conf.d/keepalive.conf` and remediate the misconfigured/drifted setting so that it enforces **`keepalive_timeout 65;`**.
- Preserve the rest of the existing file structure and verify the change before grading.
