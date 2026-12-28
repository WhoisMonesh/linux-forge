# Apache VirtualHost for audit.corp.internal

Compliance scan reported a policy violation on **`Apache VirtualHost for audit.corp.internal`**. A full configuration file is already staged at **`/etc/apache2/sites-available/audit.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/sites-available/audit.conf` and remediate the misconfigured/drifted setting so that it enforces **`ServerName audit.corp.internal`**.
- Enable the config by linking `/etc/apache2/sites-enabled/audit.conf` to `/etc/apache2/sites-available/audit.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
