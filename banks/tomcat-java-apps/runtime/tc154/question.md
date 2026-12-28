# Tomcat JNDI DataSource for gateway

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for gateway`**. A full configuration file is already staged at **`/opt/tomcat-gateway/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-gateway/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/gatewayDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
