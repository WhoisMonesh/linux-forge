# Tomcat RBAC Role Config for jobs

Traffic monitoring reported degraded or misrouted responses for **`Tomcat RBAC Role Config for jobs`**. A full configuration file is already staged at **`/opt/tomcat-jobs/conf/tomcat-users.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-jobs/conf/tomcat-users.xml` and remediate the misconfigured/drifted setting so that it enforces **`username="deploy-jobs"`**.
- Enforce strict file permissions `0600` on `/opt/tomcat-jobs/conf/tomcat-users.xml`.
- Preserve the rest of the existing file structure and verify the change before grading.
