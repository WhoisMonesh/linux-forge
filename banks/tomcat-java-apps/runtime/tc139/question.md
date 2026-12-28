# Tomcat JNDI DataSource for dashboard

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for dashboard`**. A full configuration file is already staged at **`/opt/tomcat-dashboard/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-dashboard/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/dashboardDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
