# Weekday Staging Startup Cron

Configuration drift was detected during routine verification for **`Weekday Staging Startup Cron`**. A full configuration file is already staged at **`/etc/cron.d/staging-start`**.

**Requirements:**
- Inspect the existing configuration in `/etc/cron.d/staging-start` and remediate the misconfigured/drifted setting so that it enforces **`0 7 * * 1-5 root /usr/local/bin/staging-start.sh`**.
- Preserve the rest of the existing file structure and verify the change before grading.
