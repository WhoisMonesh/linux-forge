# Tomcat JNDI DataSource for accounts

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for accounts`**. A full configuration file is already staged at **`/opt/tomcat-accounts/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-accounts/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/accountsDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
