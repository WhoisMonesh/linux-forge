# Apache VirtualHost for checkout.corp.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Traffic monitoring reported degraded or misrouted responses for **`Apache VirtualHost for checkout.corp.internal`**. A full configuration file is already staged at **`/etc/apache2/sites-available/checkout.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/sites-available/checkout.conf` and remediate the misconfigured/drifted setting so that it enforces **`ServerName checkout.corp.internal`**.
- Enable the config by linking `/etc/apache2/sites-enabled/checkout.conf` to `/etc/apache2/sites-available/checkout.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
