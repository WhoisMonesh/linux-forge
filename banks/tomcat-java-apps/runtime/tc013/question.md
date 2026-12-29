# Tomcat HTTP Connector Port 8412 for cdn

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Traffic monitoring reported degraded or misrouted responses for **`Tomcat HTTP Connector Port 8412 for cdn`**. A full configuration file is already staged at **`/opt/tomcat-cdn/conf/server.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-cdn/conf/server.xml` and remediate the misconfigured/drifted setting so that it enforces **`port="8412"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
