# Nginx Reverse Proxy for graphql-gw

Traffic monitoring reported degraded or misrouted responses for **`Nginx Reverse Proxy for graphql-gw`**. A full configuration file is already staged at **`/etc/nginx/sites-available/graphql-gw.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/nginx/sites-available/graphql-gw.conf` and remediate the misconfigured/drifted setting so that it enforces **`127.0.0.1:8124`**.
- Enable the config by linking `/etc/nginx/sites-enabled/graphql-gw.conf` to `/etc/nginx/sites-available/graphql-gw.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
