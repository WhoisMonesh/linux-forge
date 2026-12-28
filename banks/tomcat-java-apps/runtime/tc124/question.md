# Tomcat JNDI DataSource for api

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for api`**. A full configuration file is already staged at **`/opt/tomcat-api/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-api/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/apiDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
