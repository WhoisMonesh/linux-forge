# Daily TLS Expiry Check Cron

Configuration drift was detected during routine verification for **`Daily TLS Expiry Check Cron`**. A full configuration file is already staged at **`/etc/cron.d/cert-check`**.

**Requirements:**
- Inspect the existing configuration in `/etc/cron.d/cert-check` and remediate the misconfigured/drifted setting so that it enforces **`0 4 * * * root /usr/local/bin/cert-check.sh`**.
- Preserve the rest of the existing file structure and verify the change before grading.
