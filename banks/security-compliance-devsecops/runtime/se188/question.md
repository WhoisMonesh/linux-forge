# AppArmor Enforce Profile: adm (apparmor)

Compliance scan reported a policy violation on **`AppArmor Enforce Profile: adm (apparmor)`**. A full configuration file is already staged at **`/etc/apparmor.d/local/adm`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apparmor.d/local/adm` and remediate the misconfigured/drifted setting so that it enforces **`/usr/local/bin/adm`**.
- Preserve the rest of the existing file structure and verify the change before grading.
