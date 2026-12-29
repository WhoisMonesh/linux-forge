# Apache VirtualHost for booking.corp.internal

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Traffic monitoring reported degraded or misrouted responses for **`Apache VirtualHost for booking.corp.internal`**. A full configuration file is already staged at **`/etc/apache2/sites-available/booking.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/sites-available/booking.conf` and remediate the misconfigured/drifted setting so that it enforces **`ServerName booking.corp.internal`**.
- Enable the config by linking `/etc/apache2/sites-enabled/booking.conf` to `/etc/apache2/sites-available/booking.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
