# Tomcat JNDI DataSource for erp

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for erp`**. A full configuration file is already staged at **`/opt/tomcat-erp/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-erp/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/erpDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
