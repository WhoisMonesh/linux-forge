# Tomcat HTTP Connector Port 8407 for billing

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Traffic monitoring reported degraded or misrouted responses for **`Tomcat HTTP Connector Port 8407 for billing`**. A full configuration file is already staged at **`/opt/tomcat-billing/conf/server.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-billing/conf/server.xml` and remediate the misconfigured/drifted setting so that it enforces **`port="8407"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
