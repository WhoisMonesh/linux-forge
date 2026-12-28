# Nginx Reverse Proxy for email-worker

Traffic monitoring reported degraded or misrouted responses for **`Nginx Reverse Proxy for email-worker`**. A full configuration file is already staged at **`/etc/nginx/sites-available/email-worker.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/nginx/sites-available/email-worker.conf` and remediate the misconfigured/drifted setting so that it enforces **`127.0.0.1:8129`**.
- Enable the config by linking `/etc/nginx/sites-enabled/email-worker.conf` to `/etc/nginx/sites-available/email-worker.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
