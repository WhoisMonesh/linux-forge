# Tomcat JNDI DataSource for booking

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for booking`**. A full configuration file is already staged at **`/opt/tomcat-booking/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-booking/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/bookingDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
