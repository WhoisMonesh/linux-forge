# Apache Rewrite HTTP to HTTPS for booking

Traffic monitoring reported degraded or misrouted responses for **`Apache Rewrite HTTP to HTTPS for booking`**. A full configuration file is already staged at **`/etc/apache2/conf-available/rewrite-booking.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/conf-available/rewrite-booking.conf` and remediate the misconfigured/drifted setting so that it enforces **`https://booking.corp.internal/`**.
- Preserve the rest of the existing file structure and verify the change before grading.
