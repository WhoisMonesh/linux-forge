# Tomcat JNDI DataSource for events

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for events`**. A full configuration file is already staged at **`/opt/tomcat-events/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-events/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/eventsDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
