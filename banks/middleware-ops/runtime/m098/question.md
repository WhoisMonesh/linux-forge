# Daily GeoIP DB Update Cron

Configuration drift was detected during routine verification for **`Daily GeoIP DB Update Cron`**. A full configuration file is already staged at **`/etc/cron.d/geoip-update`**.

**Requirements:**
- Inspect the existing configuration in `/etc/cron.d/geoip-update` and remediate the misconfigured/drifted setting so that it enforces **`45 3 * * * root /usr/local/bin/geoip-update.sh`**.
- Preserve the rest of the existing file structure and verify the change before grading.
