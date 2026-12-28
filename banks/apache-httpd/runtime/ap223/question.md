# Apache Rewrite HTTP to HTTPS for inventory

Traffic monitoring reported degraded or misrouted responses for **`Apache Rewrite HTTP to HTTPS for inventory`**. A full configuration file is already staged at **`/etc/apache2/conf-available/rewrite-inventory.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/conf-available/rewrite-inventory.conf` and remediate the misconfigured/drifted setting so that it enforces **`https://inventory.corp.internal/`**.
- Preserve the rest of the existing file structure and verify the change before grading.
