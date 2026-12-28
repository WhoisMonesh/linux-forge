# AppArmor Enforce Profile: auth (apparmor)

Compliance scan reported a policy violation on **`AppArmor Enforce Profile: auth (apparmor)`**. A full configuration file is already staged at **`/etc/apparmor.d/local/auth`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apparmor.d/local/auth` and remediate the misconfigured/drifted setting so that it enforces **`/usr/local/bin/auth`**.
- Preserve the rest of the existing file structure and verify the change before grading.
