# AppArmor Enforce Profile: file (apparmor)

Compliance scan reported a policy violation on **`AppArmor Enforce Profile: file (apparmor)`**. A full configuration file is already staged at **`/etc/apparmor.d/local/file`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apparmor.d/local/file` and remediate the misconfigured/drifted setting so that it enforces **`/usr/local/bin/file`**.
- Preserve the rest of the existing file structure and verify the change before grading.
