# Tomcat JNDI DataSource for members

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for members`**. A full configuration file is already staged at **`/opt/tomcat-members/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-members/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/membersDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
