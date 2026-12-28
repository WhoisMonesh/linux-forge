# Configure Nginx Rate Limit Zone

Traffic monitoring reported degraded or misrouted responses for **`Configure Nginx Rate Limit Zone`**. A full configuration file is already staged at **`/etc/nginx/conf.d/limitreq.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/nginx/conf.d/limitreq.conf` and remediate the misconfigured/drifted setting so that it enforces **`limit_req_zone`**.
- Preserve the rest of the existing file structure and verify the change before grading.
