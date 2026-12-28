# Tomcat JNDI DataSource for links

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for links`**. A full configuration file is already staged at **`/opt/tomcat-links/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-links/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/linksDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
