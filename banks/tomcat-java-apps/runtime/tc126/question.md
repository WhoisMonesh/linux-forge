# Tomcat JNDI DataSource for audit

Compliance scan reported a policy violation on **`Tomcat JNDI DataSource for audit`**. A full configuration file is already staged at **`/opt/tomcat-audit/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-audit/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/auditDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
