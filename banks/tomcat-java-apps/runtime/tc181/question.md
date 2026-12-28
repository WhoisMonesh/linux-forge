# Tomcat RBAC Role Config for accounts

Traffic monitoring reported degraded or misrouted responses for **`Tomcat RBAC Role Config for accounts`**. A full configuration file is already staged at **`/opt/tomcat-accounts/conf/tomcat-users.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-accounts/conf/tomcat-users.xml` and remediate the misconfigured/drifted setting so that it enforces **`username="deploy-accounts"`**.
- Enforce strict file permissions `0600` on `/opt/tomcat-accounts/conf/tomcat-users.xml`.
- Preserve the rest of the existing file structure and verify the change before grading.
