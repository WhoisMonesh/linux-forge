# Tomcat JNDI DataSource for notify

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for notify`**. A full configuration file is already staged at **`/opt/tomcat-notify/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-notify/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/notifyDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
