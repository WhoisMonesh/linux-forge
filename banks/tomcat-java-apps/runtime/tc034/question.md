# Tomcat HTTP Connector Port 8433 for gateway

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Traffic monitoring reported degraded or misrouted responses for **`Tomcat HTTP Connector Port 8433 for gateway`**. A full configuration file is already staged at **`/opt/tomcat-gateway/conf/server.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-gateway/conf/server.xml` and remediate the misconfigured/drifted setting so that it enforces **`port="8433"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
