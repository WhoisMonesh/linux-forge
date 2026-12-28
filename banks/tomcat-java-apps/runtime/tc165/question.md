# Tomcat JNDI DataSource for jobs

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for jobs`**. A full configuration file is already staged at **`/opt/tomcat-jobs/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-jobs/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/jobsDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
