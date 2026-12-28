# Tomcat JNDI DataSource for loyalty

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for loyalty`**. A full configuration file is already staged at **`/opt/tomcat-loyalty/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-loyalty/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/loyaltyDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
