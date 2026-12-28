# Tomcat JNDI DataSource for identity

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for identity`**. A full configuration file is already staged at **`/opt/tomcat-identity/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-identity/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/identityDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
