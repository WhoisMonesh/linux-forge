# Tomcat RBAC Role Config for cart

Traffic monitoring reported degraded or misrouted responses for **`Tomcat RBAC Role Config for cart`**. A full configuration file is already staged at **`/opt/tomcat-cart/conf/tomcat-users.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-cart/conf/tomcat-users.xml` and remediate the misconfigured/drifted setting so that it enforces **`username="deploy-cart"`**.
- Enforce strict file permissions `0600` on `/opt/tomcat-cart/conf/tomcat-users.xml`.
- Preserve the rest of the existing file structure and verify the change before grading.
