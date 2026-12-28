# Nginx Reverse Proxy for audit-api

Compliance scan reported a policy violation on **`Nginx Reverse Proxy for audit-api`**. A full configuration file is already staged at **`/etc/nginx/sites-available/audit-api.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/nginx/sites-available/audit-api.conf` and remediate the misconfigured/drifted setting so that it enforces **`127.0.0.1:8117`**.
- Enable the config by linking `/etc/nginx/sites-enabled/audit-api.conf` to `/etc/nginx/sites-available/audit-api.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
