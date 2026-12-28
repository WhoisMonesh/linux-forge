# Tomcat JNDI DataSource for catalog

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for catalog`**. A full configuration file is already staged at **`/opt/tomcat-catalog/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-catalog/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/catalogDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
