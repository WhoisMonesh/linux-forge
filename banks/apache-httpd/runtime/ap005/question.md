# Apache VirtualHost for assets.corp.internal

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Traffic monitoring reported degraded or misrouted responses for **`Apache VirtualHost for assets.corp.internal`**. A full configuration file is already staged at **`/etc/apache2/sites-available/assets.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/sites-available/assets.conf` and remediate the misconfigured/drifted setting so that it enforces **`ServerName assets.corp.internal`**.
- Enable the config by linking `/etc/apache2/sites-enabled/assets.conf` to `/etc/apache2/sites-available/assets.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
