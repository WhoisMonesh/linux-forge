# Tomcat JNDI DataSource for partner

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for partner`**. A full configuration file is already staged at **`/opt/tomcat-partner/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-partner/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/partnerDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
