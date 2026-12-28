# Tomcat JNDI DataSource for oauth

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for oauth`**. A full configuration file is already staged at **`/opt/tomcat-oauth/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-oauth/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/oauthDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
