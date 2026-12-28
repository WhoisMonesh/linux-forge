# AppArmor Enforce Profile: boot (apparmor)

Compliance scan reported a policy violation on **`AppArmor Enforce Profile: boot (apparmor)`**. A full configuration file is already staged at **`/etc/apparmor.d/local/boot`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apparmor.d/local/boot` and remediate the misconfigured/drifted setting so that it enforces **`/usr/local/bin/boot`**.
- Preserve the rest of the existing file structure and verify the change before grading.
