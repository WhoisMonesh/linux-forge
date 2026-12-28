# Tomcat JNDI DataSource for orders

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for orders`**. A full configuration file is already staged at **`/opt/tomcat-orders/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-orders/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/ordersDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
