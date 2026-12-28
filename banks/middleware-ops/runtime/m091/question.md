# Weekly /tmp Cleanup Cron

Configuration drift was detected during routine verification for **`Weekly /tmp Cleanup Cron`**. A full configuration file is already staged at **`/etc/cron.d/tmp-prune`**.

**Requirements:**
- Inspect the existing configuration in `/etc/cron.d/tmp-prune` and remediate the misconfigured/drifted setting so that it enforces **`0 0 * * 0 root /usr/local/bin/tmp-prune.sh`**.
- Preserve the rest of the existing file structure and verify the change before grading.
