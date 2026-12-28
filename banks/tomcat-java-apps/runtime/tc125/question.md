# Tomcat JNDI DataSource for assets

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for assets`**. A full configuration file is already staged at **`/opt/tomcat-assets/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-assets/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/assetsDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
