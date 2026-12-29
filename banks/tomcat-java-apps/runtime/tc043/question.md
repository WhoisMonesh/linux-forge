# Tomcat HTTP Connector Port 8442 for inventory

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Traffic monitoring reported degraded or misrouted responses for **`Tomcat HTTP Connector Port 8442 for inventory`**. A full configuration file is already staged at **`/opt/tomcat-inventory/conf/server.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-inventory/conf/server.xml` and remediate the misconfigured/drifted setting so that it enforces **`port="8442"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
