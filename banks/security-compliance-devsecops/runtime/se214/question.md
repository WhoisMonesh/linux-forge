# AppArmor Enforce Profile: db (apparmor)

Compliance scan reported a policy violation on **`AppArmor Enforce Profile: db (apparmor)`**. A full configuration file is already staged at **`/etc/apparmor.d/local/db`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apparmor.d/local/db` and remediate the misconfigured/drifted setting so that it enforces **`/usr/local/bin/db`**.
- Preserve the rest of the existing file structure and verify the change before grading.
