# Apache VirtualHost for fraud.corp.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Traffic monitoring reported degraded or misrouted responses for **`Apache VirtualHost for fraud.corp.internal`**. A full configuration file is already staged at **`/etc/apache2/sites-available/fraud.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/sites-available/fraud.conf` and remediate the misconfigured/drifted setting so that it enforces **`ServerName fraud.corp.internal`**.
- Enable the config by linking `/etc/apache2/sites-enabled/fraud.conf` to `/etc/apache2/sites-available/fraud.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
