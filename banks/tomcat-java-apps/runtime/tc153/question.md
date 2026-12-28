# Tomcat JNDI DataSource for fraud

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for fraud`**. A full configuration file is already staged at **`/opt/tomcat-fraud/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-fraud/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/fraudDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
