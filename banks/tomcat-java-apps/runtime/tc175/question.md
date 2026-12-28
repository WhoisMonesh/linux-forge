# Tomcat JNDI DataSource for metrics

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for metrics`**. A full configuration file is already staged at **`/opt/tomcat-metrics/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-metrics/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/metricsDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
