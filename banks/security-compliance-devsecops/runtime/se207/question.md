# AppArmor Enforce Profile: ci (apparmor)

Compliance scan reported a policy violation on **`AppArmor Enforce Profile: ci (apparmor)`**. A full configuration file is already staged at **`/etc/apparmor.d/local/ci`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apparmor.d/local/ci` and remediate the misconfigured/drifted setting so that it enforces **`/usr/local/bin/ci`**.
- Preserve the rest of the existing file structure and verify the change before grading.
