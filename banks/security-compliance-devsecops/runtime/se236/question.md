# AppArmor Enforce Profile: iam (apparmor)

Compliance scan reported a policy violation on **`AppArmor Enforce Profile: iam (apparmor)`**. A full configuration file is already staged at **`/etc/apparmor.d/local/iam`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apparmor.d/local/iam` and remediate the misconfigured/drifted setting so that it enforces **`/usr/local/bin/iam`**.
- Preserve the rest of the existing file structure and verify the change before grading.
