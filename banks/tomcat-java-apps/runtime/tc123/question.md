# Tomcat JNDI DataSource for analytics

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for analytics`**. A full configuration file is already staged at **`/opt/tomcat-analytics/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-analytics/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/analyticsDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
