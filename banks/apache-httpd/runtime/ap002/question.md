# Apache VirtualHost for admin.corp.internal

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Traffic monitoring reported degraded or misrouted responses for **`Apache VirtualHost for admin.corp.internal`**. A full configuration file is already staged at **`/etc/apache2/sites-available/admin.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/sites-available/admin.conf` and remediate the misconfigured/drifted setting so that it enforces **`ServerName admin.corp.internal`**.
- Enable the config by linking `/etc/apache2/sites-enabled/admin.conf` to `/etc/apache2/sites-available/admin.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
