# Hourly Metrics Flush Cron

Configuration drift was detected during routine verification for **`Hourly Metrics Flush Cron`**. A full configuration file is already staged at **`/etc/cron.d/metrics-flush`**.

**Requirements:**
- Inspect the existing configuration in `/etc/cron.d/metrics-flush` and remediate the misconfigured/drifted setting so that it enforces **`0 * * * * root /usr/local/bin/metrics-flush.sh`**.
- Preserve the rest of the existing file structure and verify the change before grading.
