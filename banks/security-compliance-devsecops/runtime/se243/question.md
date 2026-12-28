# AppArmor Enforce Profile: kiosk (apparmor)

Compliance scan reported a policy violation on **`AppArmor Enforce Profile: kiosk (apparmor)`**. A full configuration file is already staged at **`/etc/apparmor.d/local/kiosk`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apparmor.d/local/kiosk` and remediate the misconfigured/drifted setting so that it enforces **`/usr/local/bin/kiosk`**.
- Preserve the rest of the existing file structure and verify the change before grading.
