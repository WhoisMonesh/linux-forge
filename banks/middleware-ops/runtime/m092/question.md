# Weekly Security Baseline Scan Cron

Configuration drift was detected during routine verification for **`Weekly Security Baseline Scan Cron`**. A full configuration file is already staged at **`/etc/cron.d/sec-scan`**.

**Requirements:**
- Inspect the existing configuration in `/etc/cron.d/sec-scan` and remediate the misconfigured/drifted setting so that it enforces **`0 2 * * 0 root /usr/local/bin/sec-scan.sh`**.
- Preserve the rest of the existing file structure and verify the change before grading.
