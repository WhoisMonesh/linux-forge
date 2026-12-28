# Tomcat JNDI DataSource for inventory

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for inventory`**. A full configuration file is already staged at **`/opt/tomcat-inventory/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-inventory/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/inventoryDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
