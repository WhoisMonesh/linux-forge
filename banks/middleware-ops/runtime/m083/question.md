# Nightly Nginx Log Rotation Cron

Traffic monitoring reported degraded or misrouted responses for **`Nightly Nginx Log Rotation Cron`**. A full configuration file is already staged at **`/etc/cron.d/nginx-rotate`**.

**Requirements:**
- Inspect the existing configuration in `/etc/cron.d/nginx-rotate` and remediate the misconfigured/drifted setting so that it enforces **`0 3 * * * root /usr/local/bin/nginx-rotate.sh`**.
- Preserve the rest of the existing file structure and verify the change before grading.
