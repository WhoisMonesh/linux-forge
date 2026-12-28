# Set 14-Day Journald Retention

Configuration drift was detected during routine verification for **`Set 14-Day Journald Retention`**. A full configuration file is already staged at **`/etc/systemd/journald.conf.d/retention.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/journald.conf.d/retention.conf` and remediate the misconfigured/drifted setting so that it enforces **`MaxRetentionSec=14day`**.
- Preserve the rest of the existing file structure and verify the change before grading.
