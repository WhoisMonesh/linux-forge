# Tomcat HTTP Connector Port 8418 for dashboard

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Traffic monitoring reported degraded or misrouted responses for **`Tomcat HTTP Connector Port 8418 for dashboard`**. A full configuration file is already staged at **`/opt/tomcat-dashboard/conf/server.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-dashboard/conf/server.xml` and remediate the misconfigured/drifted setting so that it enforces **`port="8418"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
