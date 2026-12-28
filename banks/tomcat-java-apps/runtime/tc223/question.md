# Tomcat RBAC Role Config for inventory

Traffic monitoring reported degraded or misrouted responses for **`Tomcat RBAC Role Config for inventory`**. A full configuration file is already staged at **`/opt/tomcat-inventory/conf/tomcat-users.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-inventory/conf/tomcat-users.xml` and remediate the misconfigured/drifted setting so that it enforces **`username="deploy-inventory"`**.
- Enforce strict file permissions `0600` on `/opt/tomcat-inventory/conf/tomcat-users.xml`.
- Preserve the rest of the existing file structure and verify the change before grading.
