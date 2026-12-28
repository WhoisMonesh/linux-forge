# Tomcat JNDI DataSource for media

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for media`**. A full configuration file is already staged at **`/opt/tomcat-media/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-media/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/mediaDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
