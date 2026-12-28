# Apache VirtualHost for blog.corp.internal

Traffic monitoring reported degraded or misrouted responses for **`Apache VirtualHost for blog.corp.internal`**. A full configuration file is already staged at **`/etc/apache2/sites-available/blog.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/sites-available/blog.conf` and remediate the misconfigured/drifted setting so that it enforces **`ServerName blog.corp.internal`**.
- Enable the config by linking `/etc/apache2/sites-enabled/blog.conf` to `/etc/apache2/sites-available/blog.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
