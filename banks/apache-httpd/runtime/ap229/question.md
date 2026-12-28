# Apache Rewrite HTTP to HTTPS for links

Traffic monitoring reported degraded or misrouted responses for **`Apache Rewrite HTTP to HTTPS for links`**. A full configuration file is already staged at **`/etc/apache2/conf-available/rewrite-links.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/conf-available/rewrite-links.conf` and remediate the misconfigured/drifted setting so that it enforces **`https://links.corp.internal/`**.
- Preserve the rest of the existing file structure and verify the change before grading.
