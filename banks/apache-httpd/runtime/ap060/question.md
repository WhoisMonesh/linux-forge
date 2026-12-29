# Apache VirtualHost for partner.corp.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Traffic monitoring reported degraded or misrouted responses for **`Apache VirtualHost for partner.corp.internal`**. A full configuration file is already staged at **`/etc/apache2/sites-available/partner.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/sites-available/partner.conf` and remediate the misconfigured/drifted setting so that it enforces **`ServerName partner.corp.internal`**.
- Enable the config by linking `/etc/apache2/sites-enabled/partner.conf` to `/etc/apache2/sites-available/partner.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
