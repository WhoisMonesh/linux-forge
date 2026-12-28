# Raise Nginx Max Upload Size

Traffic monitoring reported degraded or misrouted responses for **`Raise Nginx Max Upload Size`**. A full configuration file is already staged at **`/etc/nginx/conf.d/upload.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/nginx/conf.d/upload.conf` and remediate the misconfigured/drifted setting so that it enforces **`client_max_body_size 50m;`**.
- Preserve the rest of the existing file structure and verify the change before grading.
