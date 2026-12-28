# Hide Nginx Server Version Token

Traffic monitoring reported degraded or misrouted responses for **`Hide Nginx Server Version Token`**. A full configuration file is already staged at **`/etc/nginx/conf.d/tokens.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/nginx/conf.d/tokens.conf` and remediate the misconfigured/drifted setting so that it enforces **`server_tokens off;`**.
- Preserve the rest of the existing file structure and verify the change before grading.
