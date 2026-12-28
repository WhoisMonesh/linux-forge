# AppArmor Enforce Profile: blob (apparmor)

Compliance scan reported a policy violation on **`AppArmor Enforce Profile: blob (apparmor)`**. A full configuration file is already staged at **`/etc/apparmor.d/local/blob`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apparmor.d/local/blob` and remediate the misconfigured/drifted setting so that it enforces **`/usr/local/bin/blob`**.
- Preserve the rest of the existing file structure and verify the change before grading.
