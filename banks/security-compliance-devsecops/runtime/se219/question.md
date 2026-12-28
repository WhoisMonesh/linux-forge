# AppArmor Enforce Profile: evt (apparmor)

Compliance scan reported a policy violation on **`AppArmor Enforce Profile: evt (apparmor)`**. A full configuration file is already staged at **`/etc/apparmor.d/local/evt`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apparmor.d/local/evt` and remediate the misconfigured/drifted setting so that it enforces **`/usr/local/bin/evt`**.
- Preserve the rest of the existing file structure and verify the change before grading.
