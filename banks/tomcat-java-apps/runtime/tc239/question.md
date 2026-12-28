# Tomcat RBAC Role Config for orders

Traffic monitoring reported degraded or misrouted responses for **`Tomcat RBAC Role Config for orders`**. A full configuration file is already staged at **`/opt/tomcat-orders/conf/tomcat-users.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-orders/conf/tomcat-users.xml` and remediate the misconfigured/drifted setting so that it enforces **`username="deploy-orders"`**.
- Enforce strict file permissions `0600` on `/opt/tomcat-orders/conf/tomcat-users.xml`.
- Preserve the rest of the existing file structure and verify the change before grading.
