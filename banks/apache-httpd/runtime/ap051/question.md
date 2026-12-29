# Apache VirtualHost for mail.corp.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Traffic monitoring reported degraded or misrouted responses for **`Apache VirtualHost for mail.corp.internal`**. A full configuration file is already staged at **`/etc/apache2/sites-available/mail.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/sites-available/mail.conf` and remediate the misconfigured/drifted setting so that it enforces **`ServerName mail.corp.internal`**.
- Enable the config by linking `/etc/apache2/sites-enabled/mail.conf` to `/etc/apache2/sites-available/mail.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
