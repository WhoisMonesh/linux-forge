# Tomcat JNDI DataSource for maps

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for maps`**. A full configuration file is already staged at **`/opt/tomcat-maps/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-maps/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/mapsDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
