# Increase Nginx Proxy Buffers

Traffic monitoring reported degraded or misrouted responses for **`Increase Nginx Proxy Buffers`**. A full configuration file is already staged at **`/etc/nginx/conf.d/proxybuf.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/nginx/conf.d/proxybuf.conf` and remediate the misconfigured/drifted setting so that it enforces **`proxy_buffer_size 128k;`**.
- Preserve the rest of the existing file structure and verify the change before grading.
