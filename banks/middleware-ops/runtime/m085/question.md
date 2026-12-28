# Daily S3 Backup Sync Cron

Configuration drift was detected during routine verification for **`Daily S3 Backup Sync Cron`**. A full configuration file is already staged at **`/etc/cron.d/s3-sync`**.

**Requirements:**
- Inspect the existing configuration in `/etc/cron.d/s3-sync` and remediate the misconfigured/drifted setting so that it enforces **`0 5 * * * root /usr/local/bin/s3-sync.sh`**.
- Preserve the rest of the existing file structure and verify the change before grading.
