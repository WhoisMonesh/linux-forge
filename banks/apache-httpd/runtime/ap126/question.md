# Apache SSL VirtualHost for audit

Compliance scan reported a policy violation on **`Apache SSL VirtualHost for audit`**. A full configuration file is already staged at **`/etc/apache2/sites-available/audit-ssl.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/sites-available/audit-ssl.conf` and remediate the misconfigured/drifted setting so that it enforces **`SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1`**.
- Preserve the rest of the existing file structure and verify the change before grading.
