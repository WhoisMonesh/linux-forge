# Tomcat JNDI DataSource for downloads

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for downloads`**. A full configuration file is already staged at **`/opt/tomcat-downloads/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-downloads/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/downloadsDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
