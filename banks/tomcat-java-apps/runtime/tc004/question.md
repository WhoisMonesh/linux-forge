# Tomcat HTTP Connector Port 8403 for api

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Traffic monitoring reported degraded or misrouted responses for **`Tomcat HTTP Connector Port 8403 for api`**. A full configuration file is already staged at **`/opt/tomcat-api/conf/server.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-api/conf/server.xml` and remediate the misconfigured/drifted setting so that it enforces **`port="8403"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
