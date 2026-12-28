# Apache Security Headers & Limits for audit

Compliance scan reported a policy violation on **`Apache Security Headers & Limits for audit`**. A full configuration file is already staged at **`/etc/apache2/conf-available/sec-audit.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/conf-available/sec-audit.conf` and remediate the misconfigured/drifted setting so that it enforces **`Options -Indexes`**.
- Preserve the rest of the existing file structure and verify the change before grading.
