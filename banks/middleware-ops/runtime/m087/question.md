# 10-Minute Disk Threshold Cron

Configuration drift was detected during routine verification for **`10-Minute Disk Threshold Cron`**. A full configuration file is already staged at **`/etc/cron.d/disk-watch`**.

**Requirements:**
- Inspect the existing configuration in `/etc/cron.d/disk-watch` and remediate the misconfigured/drifted setting so that it enforces **`*/10 * * * * root /usr/local/bin/disk-watch.sh`**.
- Preserve the rest of the existing file structure and verify the change before grading.
