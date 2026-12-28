# 15-Minute Queue Depth Check Cron

Configuration drift was detected during routine verification for **`15-Minute Queue Depth Check Cron`**. A full configuration file is already staged at **`/etc/cron.d/queue-depth`**.

**Requirements:**
- Inspect the existing configuration in `/etc/cron.d/queue-depth` and remediate the misconfigured/drifted setting so that it enforces **`*/15 * * * * root /usr/local/bin/queue-depth.sh`**.
- Preserve the rest of the existing file structure and verify the change before grading.
