# Tomcat JNDI DataSource for export

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for export`**. A full configuration file is already staged at **`/opt/tomcat-export/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-export/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/exportDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
