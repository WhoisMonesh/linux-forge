# AppArmor Enforce Profile: job (apparmor)

Compliance scan reported a policy violation on **`AppArmor Enforce Profile: job (apparmor)`**. A full configuration file is already staged at **`/etc/apparmor.d/local/job`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apparmor.d/local/job` and remediate the misconfigured/drifted setting so that it enforces **`/usr/local/bin/job`**.
- Preserve the rest of the existing file structure and verify the change before grading.
