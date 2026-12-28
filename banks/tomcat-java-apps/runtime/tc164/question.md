# Tomcat JNDI DataSource for invoice

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for invoice`**. A full configuration file is already staged at **`/opt/tomcat-invoice/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-invoice/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/invoiceDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
