# Tomcat JNDI DataSource for kiosk

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for kiosk`**. A full configuration file is already staged at **`/opt/tomcat-kiosk/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-kiosk/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/kioskDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
