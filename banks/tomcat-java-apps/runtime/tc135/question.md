# Tomcat JNDI DataSource for checkout

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for checkout`**. A full configuration file is already staged at **`/opt/tomcat-checkout/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-checkout/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/checkoutDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
