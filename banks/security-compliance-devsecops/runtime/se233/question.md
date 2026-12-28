# AppArmor Enforce Profile: ha (apparmor)

Compliance scan reported a policy violation on **`AppArmor Enforce Profile: ha (apparmor)`**. A full configuration file is already staged at **`/etc/apparmor.d/local/ha`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apparmor.d/local/ha` and remediate the misconfigured/drifted setting so that it enforces **`/usr/local/bin/ha`**.
- Preserve the rest of the existing file structure and verify the change before grading.
