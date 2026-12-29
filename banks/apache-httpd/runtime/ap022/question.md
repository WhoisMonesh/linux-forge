# Apache VirtualHost for downloads.corp.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Traffic monitoring reported degraded or misrouted responses for **`Apache VirtualHost for downloads.corp.internal`**. A full configuration file is already staged at **`/etc/apache2/sites-available/downloads.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/sites-available/downloads.conf` and remediate the misconfigured/drifted setting so that it enforces **`ServerName downloads.corp.internal`**.
- Enable the config by linking `/etc/apache2/sites-enabled/downloads.conf` to `/etc/apache2/sites-available/downloads.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
