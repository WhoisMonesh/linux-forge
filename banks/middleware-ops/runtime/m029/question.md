# Nginx Reverse Proxy for pdf-worker

Traffic monitoring reported degraded or misrouted responses for **`Nginx Reverse Proxy for pdf-worker`**. A full configuration file is already staged at **`/etc/nginx/sites-available/pdf-worker.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/nginx/sites-available/pdf-worker.conf` and remediate the misconfigured/drifted setting so that it enforces **`127.0.0.1:8128`**.
- Enable the config by linking `/etc/nginx/sites-enabled/pdf-worker.conf` to `/etc/nginx/sites-available/pdf-worker.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
