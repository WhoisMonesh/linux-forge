# AppArmor Enforce Profile: app (apparmor)

Compliance scan reported a policy violation on **`AppArmor Enforce Profile: app (apparmor)`**. A full configuration file is already staged at **`/etc/apparmor.d/local/app`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apparmor.d/local/app` and remediate the misconfigured/drifted setting so that it enforces **`/usr/local/bin/app`**.
- Preserve the rest of the existing file structure and verify the change before grading.
