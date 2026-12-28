# AppArmor Enforce Profile: meta (apparmor)

Compliance scan reported a policy violation on **`AppArmor Enforce Profile: meta (apparmor)`**. A full configuration file is already staged at **`/etc/apparmor.d/local/meta`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apparmor.d/local/meta` and remediate the misconfigured/drifted setting so that it enforces **`/usr/local/bin/meta`**.
- Preserve the rest of the existing file structure and verify the change before grading.
