# Tomcat RBAC Role Config for docs

Traffic monitoring reported degraded or misrouted responses for **`Tomcat RBAC Role Config for docs`**. A full configuration file is already staged at **`/opt/tomcat-docs/conf/tomcat-users.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-docs/conf/tomcat-users.xml` and remediate the misconfigured/drifted setting so that it enforces **`username="deploy-docs"`**.
- Enforce strict file permissions `0600` on `/opt/tomcat-docs/conf/tomcat-users.xml`.
- Preserve the rest of the existing file structure and verify the change before grading.
