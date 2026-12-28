# Nginx Reverse Proxy for chat-api

Traffic monitoring reported degraded or misrouted responses for **`Nginx Reverse Proxy for chat-api`**. A full configuration file is already staged at **`/etc/nginx/sites-available/chat-api.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/nginx/sites-available/chat-api.conf` and remediate the misconfigured/drifted setting so that it enforces **`127.0.0.1:8116`**.
- Enable the config by linking `/etc/nginx/sites-enabled/chat-api.conf` to `/etc/nginx/sites-available/chat-api.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
