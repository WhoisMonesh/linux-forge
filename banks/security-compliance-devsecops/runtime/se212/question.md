# AppArmor Enforce Profile: cron (apparmor)

Compliance scan reported a policy violation on **`AppArmor Enforce Profile: cron (apparmor)`**. A full configuration file is already staged at **`/etc/apparmor.d/local/cron`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apparmor.d/local/cron` and remediate the misconfigured/drifted setting so that it enforces **`/usr/local/bin/cron`**.
- Preserve the rest of the existing file structure and verify the change before grading.
