# Apache ProxyPass Reverse for finance

Traffic monitoring reported degraded or misrouted responses for **`Apache ProxyPass Reverse for finance`**. A full configuration file is already staged at **`/etc/apache2/conf-available/proxy-finance.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/conf-available/proxy-finance.conf` and remediate the misconfigured/drifted setting so that it enforces **`127.0.0.1:9228/finance`**.
- Preserve the rest of the existing file structure and verify the change before grading.
