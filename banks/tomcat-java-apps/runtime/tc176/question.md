# Tomcat JNDI DataSource for mobile

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for mobile`**. A full configuration file is already staged at **`/opt/tomcat-mobile/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-mobile/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/mobileDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
