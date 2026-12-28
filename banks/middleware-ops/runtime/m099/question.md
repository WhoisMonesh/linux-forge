# Nightly Staging Shutdown Cron

Configuration drift was detected during routine verification for **`Nightly Staging Shutdown Cron`**. A full configuration file is already staged at **`/etc/cron.d/staging-stop`**.

**Requirements:**
- Inspect the existing configuration in `/etc/cron.d/staging-stop` and remediate the misconfigured/drifted setting so that it enforces **`0 22 * * * root /usr/local/bin/staging-stop.sh`**.
- Preserve the rest of the existing file structure and verify the change before grading.
