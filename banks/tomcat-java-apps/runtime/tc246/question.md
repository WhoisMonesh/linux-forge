# Tomcat Systemd Service Unit for audit

Compliance scan reported a policy violation on **`Tomcat Systemd Service Unit for audit`**. A full configuration file is already staged at **`/etc/systemd/system/tomcat-audit.service`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/tomcat-audit.service` and remediate the misconfigured/drifted setting so that it enforces **`Description=Apache Tomcat for audit`**.
- Preserve the rest of the existing file structure and verify the change before grading.
