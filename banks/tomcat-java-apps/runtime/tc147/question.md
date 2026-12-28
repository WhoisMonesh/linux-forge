# Tomcat JNDI DataSource for feed

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for feed`**. A full configuration file is already staged at **`/opt/tomcat-feed/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-feed/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/feedDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
