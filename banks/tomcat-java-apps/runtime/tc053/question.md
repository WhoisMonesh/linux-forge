# Tomcat HTTP Connector Port 8452 for media

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Traffic monitoring reported degraded or misrouted responses for **`Tomcat HTTP Connector Port 8452 for media`**. A full configuration file is already staged at **`/opt/tomcat-media/conf/server.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-media/conf/server.xml` and remediate the misconfigured/drifted setting so that it enforces **`port="8452"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
