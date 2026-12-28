# AppArmor Enforce Profile: fw (apparmor)

Compliance scan reported a policy violation on **`AppArmor Enforce Profile: fw (apparmor)`**. A full configuration file is already staged at **`/etc/apparmor.d/local/fw`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apparmor.d/local/fw` and remediate the misconfigured/drifted setting so that it enforces **`/usr/local/bin/fw`**.
- Preserve the rest of the existing file structure and verify the change before grading.
