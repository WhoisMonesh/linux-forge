# Tomcat HTTP Connector Port 8400 for accounts

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Traffic monitoring reported degraded or misrouted responses for **`Tomcat HTTP Connector Port 8400 for accounts`**. A full configuration file is already staged at **`/opt/tomcat-accounts/conf/server.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-accounts/conf/server.xml` and remediate the misconfigured/drifted setting so that it enforces **`port="8400"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
