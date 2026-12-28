# AppArmor Enforce Profile: hook (apparmor)

Compliance scan reported a policy violation on **`AppArmor Enforce Profile: hook (apparmor)`**. A full configuration file is already staged at **`/etc/apparmor.d/local/hook`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apparmor.d/local/hook` and remediate the misconfigured/drifted setting so that it enforces **`/usr/local/bin/hook`**.
- Preserve the rest of the existing file structure and verify the change before grading.
