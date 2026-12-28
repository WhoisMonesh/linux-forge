# Restrict Nginx to TLS 1.2/1.3

Traffic monitoring reported degraded or misrouted responses for **`Restrict Nginx to TLS 1.2/1.3`**. A full configuration file is already staged at **`/etc/nginx/conf.d/tls.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/nginx/conf.d/tls.conf` and remediate the misconfigured/drifted setting so that it enforces **`ssl_protocols TLSv1.2 TLSv1.3;`**.
- Preserve the rest of the existing file structure and verify the change before grading.
