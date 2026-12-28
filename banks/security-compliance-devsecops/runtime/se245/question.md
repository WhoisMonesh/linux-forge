# AppArmor Enforce Profile: mail (apparmor)

Compliance scan reported a policy violation on **`AppArmor Enforce Profile: mail (apparmor)`**. A full configuration file is already staged at **`/etc/apparmor.d/local/mail`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apparmor.d/local/mail` and remediate the misconfigured/drifted setting so that it enforces **`/usr/local/bin/mail`**.
- Preserve the rest of the existing file structure and verify the change before grading.
