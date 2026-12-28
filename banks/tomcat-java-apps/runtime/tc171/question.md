# Tomcat JNDI DataSource for mail

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for mail`**. A full configuration file is already staged at **`/opt/tomcat-mail/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-mail/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/mailDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
