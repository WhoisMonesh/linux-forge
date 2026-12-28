# tmpfiles.d Cleanup Spec: cron (tmpfiles)

Configuration drift was detected during routine verification for **`tmpfiles.d Cleanup Spec: cron (tmpfiles)`**. A full configuration file is already staged at **`/etc/tmpfiles.d/cron.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/tmpfiles.d/cron.conf` and remediate the misconfigured/drifted setting so that it enforces **`/run/cron`**.
- Preserve the rest of the existing file structure and verify the change before grading.
