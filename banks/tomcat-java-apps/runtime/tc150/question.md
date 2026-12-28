# Tomcat JNDI DataSource for flags

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for flags`**. A full configuration file is already staged at **`/opt/tomcat-flags/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-flags/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/flagsDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
