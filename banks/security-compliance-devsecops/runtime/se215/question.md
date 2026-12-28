# AppArmor Enforce Profile: dns (apparmor)

Compliance scan reported a policy violation on **`AppArmor Enforce Profile: dns (apparmor)`**. A full configuration file is already staged at **`/etc/apparmor.d/local/dns`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apparmor.d/local/dns` and remediate the misconfigured/drifted setting so that it enforces **`/usr/local/bin/dns`**.
- Preserve the rest of the existing file structure and verify the change before grading.
