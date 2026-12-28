# Tomcat JNDI DataSource for legal

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for legal`**. A full configuration file is already staged at **`/opt/tomcat-legal/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-legal/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/legalDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
