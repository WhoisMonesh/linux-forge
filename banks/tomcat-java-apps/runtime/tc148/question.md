# Tomcat JNDI DataSource for files

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for files`**. A full configuration file is already staged at **`/opt/tomcat-files/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-files/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/filesDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
