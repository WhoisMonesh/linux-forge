# Tomcat RBAC Role Config for audit

Compliance scan reported a policy violation on **`Tomcat RBAC Role Config for audit`**. A full configuration file is already staged at **`/opt/tomcat-audit/conf/tomcat-users.xml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/tomcat-audit/conf/tomcat-users.xml` and remediate the misconfigured/drifted setting so that it enforces **`username="deploy-audit"`**.
- Enforce strict file permissions `0600` on `/opt/tomcat-audit/conf/tomcat-users.xml`.
- Preserve the rest of the existing file structure and verify the change before grading.
