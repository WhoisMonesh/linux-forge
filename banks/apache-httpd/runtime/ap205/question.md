# Apache Rewrite HTTP to HTTPS for events

Traffic monitoring reported degraded or misrouted responses for **`Apache Rewrite HTTP to HTTPS for events`**. A full configuration file is already staged at **`/etc/apache2/conf-available/rewrite-events.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/conf-available/rewrite-events.conf` and remediate the misconfigured/drifted setting so that it enforces **`https://events.corp.internal/`**.
- Preserve the rest of the existing file structure and verify the change before grading.
