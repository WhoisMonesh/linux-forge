# AppArmor Enforce Profile: key (apparmor)

Compliance scan reported a policy violation on **`AppArmor Enforce Profile: key (apparmor)`**. A full configuration file is already staged at **`/etc/apparmor.d/local/key`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apparmor.d/local/key` and remediate the misconfigured/drifted setting so that it enforces **`/usr/local/bin/key`**.
- Preserve the rest of the existing file structure and verify the change before grading.
