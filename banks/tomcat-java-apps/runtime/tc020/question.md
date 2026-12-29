# Tomcat HTTP Connector Port 8419 for data

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Traffic monitoring reported degraded or misrouted responses for **`Tomcat HTTP Connector Port 8419 for data`**. A full configuration file is already staged at **`/opt/tomcat-data/conf/server.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-data/conf/server.xml` and remediate the misconfigured/drifted setting so that it enforces **`port="8419"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
