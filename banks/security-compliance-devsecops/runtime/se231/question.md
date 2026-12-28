# AppArmor Enforce Profile: grpc (apparmor)

Compliance scan reported a policy violation on **`AppArmor Enforce Profile: grpc (apparmor)`**. A full configuration file is already staged at **`/etc/apparmor.d/local/grpc`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apparmor.d/local/grpc` and remediate the misconfigured/drifted setting so that it enforces **`/usr/local/bin/grpc`**.
- Preserve the rest of the existing file structure and verify the change before grading.
