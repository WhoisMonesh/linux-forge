# Tomcat JNDI DataSource for auth

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for auth`**. A full configuration file is already staged at **`/opt/tomcat-auth/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-auth/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/authDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
