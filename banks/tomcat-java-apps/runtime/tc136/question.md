# Tomcat JNDI DataSource for cms

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for cms`**. A full configuration file is already staged at **`/opt/tomcat-cms/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-cms/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/cmsDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
