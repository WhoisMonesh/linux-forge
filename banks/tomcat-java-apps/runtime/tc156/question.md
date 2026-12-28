# Tomcat JNDI DataSource for graphql

Traffic monitoring reported degraded or misrouted responses for **`Tomcat JNDI DataSource for graphql`**. A full configuration file is already staged at **`/opt/tomcat-graphql/conf/context.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-graphql/conf/context.xml` and remediate the misconfigured/drifted setting so that it enforces **`name="jdbc/graphqlDS"`**.
- Preserve the rest of the existing file structure and verify the change before grading.
