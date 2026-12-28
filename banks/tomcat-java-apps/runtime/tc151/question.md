# Tomcat JNDI DataSource for forms

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for forms`**. A full configuration file is already staged at **`/opt/tomcat-forms/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-forms/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/formsDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
