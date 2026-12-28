# AppArmor Enforce Profile: auto (apparmor)

Compliance scan reported a policy violation on **`AppArmor Enforce Profile: auto (apparmor)`**. A full configuration file is already staged at **`/etc/apparmor.d/local/auto`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apparmor.d/local/auto` and remediate the misconfigured/drifted setting so that it enforces **`/usr/local/bin/auto`**.
- Preserve the rest of the existing file structure and verify the change before grading.
