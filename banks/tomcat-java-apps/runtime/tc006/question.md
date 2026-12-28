# Tomcat HTTP Connector Port 8405 for audit

Compliance scan reported a policy violation on **`Tomcat HTTP Connector Port 8405 for audit`**. A full configuration file is already staged at **`/opt/tomcat-audit/conf/server.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-audit/conf/server.xml` and remediate the misconfigured/drifted setting so that it enforces **`port="8405"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
