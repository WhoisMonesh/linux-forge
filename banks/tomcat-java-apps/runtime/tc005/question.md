# Tomcat HTTP Connector Port 8404 for assets

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Traffic monitoring reported degraded or misrouted responses for **`Tomcat HTTP Connector Port 8404 for assets`**. A full configuration file is already staged at **`/opt/tomcat-assets/conf/server.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-assets/conf/server.xml` and remediate the misconfigured/drifted setting so that it enforces **`port="8404"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
