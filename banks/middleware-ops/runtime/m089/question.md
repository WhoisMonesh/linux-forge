# 30-Minute Cache Warmup Cron

Configuration drift was detected during routine verification for **`30-Minute Cache Warmup Cron`**. A full configuration file is already staged at **`/etc/cron.d/cache-warm`**.

**Requirements:**
- Inspect the existing configuration in `/etc/cron.d/cache-warm` and remediate the misconfigured/drifted setting so that it enforces **`*/30 * * * * root /usr/local/bin/cache-warm.sh`**.
- Preserve the rest of the existing file structure and verify the change before grading.
