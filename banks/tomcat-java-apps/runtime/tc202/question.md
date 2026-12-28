# Tomcat RBAC Role Config for downloads

Traffic monitoring reported degraded or misrouted responses for **`Tomcat RBAC Role Config for downloads`**. A full configuration file is already staged at **`/opt/tomcat-downloads/conf/tomcat-users.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-downloads/conf/tomcat-users.xml` and remediate the misconfigured/drifted setting so that it enforces **`username="deploy-downloads"`**.
- Enforce strict file permissions `0600` on `/opt/tomcat-downloads/conf/tomcat-users.xml`.
- Preserve the rest of the existing file structure and verify the change before grading.
