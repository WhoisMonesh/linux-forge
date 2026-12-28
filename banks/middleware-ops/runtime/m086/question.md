# 5-Minute API Health Probe Cron

Configuration drift was detected during routine verification for **`5-Minute API Health Probe Cron`**. A full configuration file is already staged at **`/etc/cron.d/api-probe`**.

**Requirements:**
- Inspect the existing configuration in `/etc/cron.d/api-probe` and remediate the misconfigured/drifted setting so that it enforces **`*/5 * * * * root /usr/local/bin/api-probe.sh`**.
- Preserve the rest of the existing file structure and verify the change before grading.
