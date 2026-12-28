# Apache ProxyPass Reverse for helpdesk

Traffic monitoring reported degraded or misrouted responses for **`Apache ProxyPass Reverse for helpdesk`**. A full configuration file is already staged at **`/etc/apache2/conf-available/proxy-helpdesk.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/conf-available/proxy-helpdesk.conf` and remediate the misconfigured/drifted setting so that it enforces **`127.0.0.1:9237/helpdesk`**.
- Preserve the rest of the existing file structure and verify the change before grading.
