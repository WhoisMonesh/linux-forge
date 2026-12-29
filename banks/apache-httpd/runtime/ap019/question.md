# Apache VirtualHost for dashboard.corp.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Traffic monitoring reported degraded or misrouted responses for **`Apache VirtualHost for dashboard.corp.internal`**. A full configuration file is already staged at **`/etc/apache2/sites-available/dashboard.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/sites-available/dashboard.conf` and remediate the misconfigured/drifted setting so that it enforces **`ServerName dashboard.corp.internal`**.
- Enable the config by linking `/etc/apache2/sites-enabled/dashboard.conf` to `/etc/apache2/sites-available/dashboard.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
