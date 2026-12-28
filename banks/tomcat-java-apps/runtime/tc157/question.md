# Tomcat JNDI DataSource for grpc

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for grpc`**. A full configuration file is already staged at **`/opt/tomcat-grpc/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-grpc/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/grpcDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
