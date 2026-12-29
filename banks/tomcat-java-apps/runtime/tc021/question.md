# Tomcat HTTP Connector Port 8420 for docs

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Traffic monitoring reported degraded or misrouted responses for **`Tomcat HTTP Connector Port 8420 for docs`**. A full configuration file is already staged at **`/opt/tomcat-docs/conf/server.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-docs/conf/server.xml` and remediate the misconfigured/drifted setting so that it enforces **`port="8420"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
