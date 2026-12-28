# Apache Rewrite HTTP to HTTPS for api

Traffic monitoring reported degraded or misrouted responses for **`Apache Rewrite HTTP to HTTPS for api`**. A full configuration file is already staged at **`/etc/apache2/conf-available/rewrite-api.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/conf-available/rewrite-api.conf` and remediate the misconfigured/drifted setting so that it enforces **`https://api.corp.internal/`**.
- Preserve the rest of the existing file structure and verify the change before grading.
