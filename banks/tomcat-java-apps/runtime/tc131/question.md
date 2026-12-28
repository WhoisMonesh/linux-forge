# Tomcat JNDI DataSource for cart

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for cart`**. A full configuration file is already staged at **`/opt/tomcat-cart/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-cart/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/cartDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
