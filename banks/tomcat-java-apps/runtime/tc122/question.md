# Tomcat JNDI DataSource for admin

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for admin`**. A full configuration file is already staged at **`/opt/tomcat-admin/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-admin/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/adminDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
