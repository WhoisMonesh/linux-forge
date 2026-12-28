# Tomcat JNDI DataSource for helpdesk

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for helpdesk`**. A full configuration file is already staged at **`/opt/tomcat-helpdesk/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-helpdesk/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/helpdeskDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
