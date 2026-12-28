# Block Empty SSH Passwords

Compliance scan reported a policy violation on **`Block Empty SSH Passwords`**. A full configuration file is already staged at **`/etc/ssh/sshd_config.d/05-empty.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/ssh/sshd_config.d/05-empty.conf` and remediate the misconfigured/drifted setting so that it enforces **`PermitEmptyPasswords no`**.
- Preserve the rest of the existing file structure and verify the change before grading.
