# Tomcat JNDI DataSource for config

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for config`**. A full configuration file is already staged at **`/opt/tomcat-config/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-config/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/configDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
