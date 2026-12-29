# Apache VirtualHost for flags.corp.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Traffic monitoring reported degraded or misrouted responses for **`Apache VirtualHost for flags.corp.internal`**. A full configuration file is already staged at **`/etc/apache2/sites-available/flags.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/sites-available/flags.conf` and remediate the misconfigured/drifted setting so that it enforces **`ServerName flags.corp.internal`**.
- Enable the config by linking `/etc/apache2/sites-enabled/flags.conf` to `/etc/apache2/sites-available/flags.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
