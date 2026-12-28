# Tomcat JNDI DataSource for docs

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for docs`**. A full configuration file is already staged at **`/opt/tomcat-docs/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-docs/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/docsDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
