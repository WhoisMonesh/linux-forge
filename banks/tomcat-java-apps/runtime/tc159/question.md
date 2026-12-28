# Tomcat JNDI DataSource for hr

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for hr`**. A full configuration file is already staged at **`/opt/tomcat-hr/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-hr/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/hrDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
