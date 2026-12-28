# Tomcat JNDI DataSource for forum

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for forum`**. A full configuration file is already staged at **`/opt/tomcat-forum/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-forum/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/forumDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
