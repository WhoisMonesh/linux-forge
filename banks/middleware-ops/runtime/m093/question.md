# Weekly Patch Report Cron

Configuration drift was detected during routine verification for **`Weekly Patch Report Cron`**. A full configuration file is already staged at **`/etc/cron.d/apt-report`**.

**Requirements:**
- Inspect the existing configuration in `/etc/cron.d/apt-report` and remediate the misconfigured/drifted setting so that it enforces **`0 3 * * 1 root /usr/local/bin/apt-report.sh`**.
- Preserve the rest of the existing file structure and verify the change before grading.
