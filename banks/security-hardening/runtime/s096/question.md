# SSH Idle Session Timeout

Compliance scan reported a policy violation on **`SSH Idle Session Timeout`**. A full configuration file is already staged at **`/etc/ssh/sshd_config.d/02-idle.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/ssh/sshd_config.d/02-idle.conf` and remediate the misconfigured/drifted setting so that it enforces **`ClientAliveInterval 300`**.
- Preserve the rest of the existing file structure and verify the change before grading.
