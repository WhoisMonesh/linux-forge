# AppArmor Enforce Profile: git (apparmor)

Compliance scan reported a policy violation on **`AppArmor Enforce Profile: git (apparmor)`**. A full configuration file is already staged at **`/etc/apparmor.d/local/git`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apparmor.d/local/git` and remediate the misconfigured/drifted setting so that it enforces **`/usr/local/bin/git`**.
- Preserve the rest of the existing file structure and verify the change before grading.
