# AppArmor Enforce Profile: fed (apparmor)

Compliance scan reported a policy violation on **`AppArmor Enforce Profile: fed (apparmor)`**. A full configuration file is already staged at **`/etc/apparmor.d/local/fed`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apparmor.d/local/fed` and remediate the misconfigured/drifted setting so that it enforces **`/usr/local/bin/fed`**.
- Preserve the rest of the existing file structure and verify the change before grading.
