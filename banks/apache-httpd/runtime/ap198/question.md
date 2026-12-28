# Apache Rewrite HTTP to HTTPS for crm

Traffic monitoring reported degraded or misrouted responses for **`Apache Rewrite HTTP to HTTPS for crm`**. A full configuration file is already staged at **`/etc/apache2/conf-available/rewrite-crm.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/conf-available/rewrite-crm.conf` and remediate the misconfigured/drifted setting so that it enforces **`https://crm.corp.internal/`**.
- Preserve the rest of the existing file structure and verify the change before grading.
