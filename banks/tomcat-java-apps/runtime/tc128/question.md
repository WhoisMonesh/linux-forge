# Tomcat JNDI DataSource for billing

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for billing`**. A full configuration file is already staged at **`/opt/tomcat-billing/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-billing/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/billingDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
