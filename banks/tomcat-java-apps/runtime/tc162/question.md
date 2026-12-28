# Tomcat JNDI DataSource for ingest

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for ingest`**. A full configuration file is already staged at **`/opt/tomcat-ingest/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-ingest/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/ingestDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
