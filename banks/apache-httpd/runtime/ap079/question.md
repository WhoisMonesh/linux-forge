# Apache ProxyPass Reverse for dashboard

Traffic monitoring reported degraded or misrouted responses for **`Apache ProxyPass Reverse for dashboard`**. A full configuration file is already staged at **`/etc/apache2/conf-available/proxy-dashboard.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/conf-available/proxy-dashboard.conf` and remediate the misconfigured/drifted setting so that it enforces **`127.0.0.1:9218/dashboard`**.
- Preserve the rest of the existing file structure and verify the change before grading.
