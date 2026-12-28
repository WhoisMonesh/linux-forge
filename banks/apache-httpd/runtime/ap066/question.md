# Apache ProxyPass Reverse for audit

Compliance scan reported a policy violation on **`Apache ProxyPass Reverse for audit`**. A full configuration file is already staged at **`/etc/apache2/conf-available/proxy-audit.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/conf-available/proxy-audit.conf` and remediate the misconfigured/drifted setting so that it enforces **`127.0.0.1:9205/audit`**.
- Preserve the rest of the existing file structure and verify the change before grading.
