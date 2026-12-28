# Tomcat JNDI DataSource for blog

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for blog`**. A full configuration file is already staged at **`/opt/tomcat-blog/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-blog/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/blogDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
