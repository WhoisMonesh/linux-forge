# Apache Rewrite HTTP to HTTPS for billing

Traffic monitoring reported degraded or misrouted responses for **`Apache Rewrite HTTP to HTTPS for billing`**. A full configuration file is already staged at **`/etc/apache2/conf-available/rewrite-billing.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/conf-available/rewrite-billing.conf` and remediate the misconfigured/drifted setting so that it enforces **`https://billing.corp.internal/`**.
- Preserve the rest of the existing file structure and verify the change before grading.
