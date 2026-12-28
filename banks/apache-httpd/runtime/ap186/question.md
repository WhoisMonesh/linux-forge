# Apache Rewrite HTTP to HTTPS for audit

Compliance scan reported a policy violation on **`Apache Rewrite HTTP to HTTPS for audit`**. A full configuration file is already staged at **`/etc/apache2/conf-available/rewrite-audit.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/conf-available/rewrite-audit.conf` and remediate the misconfigured/drifted setting so that it enforces **`https://audit.corp.internal/`**.
- Preserve the rest of the existing file structure and verify the change before grading.
