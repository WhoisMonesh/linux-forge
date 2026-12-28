# Tomcat JNDI DataSource for chat

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for chat`**. A full configuration file is already staged at **`/opt/tomcat-chat/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-chat/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/chatDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
