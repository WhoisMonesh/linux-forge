# Fail2ban Jail for SSHD

Compliance scan reported a policy violation on **`Fail2ban Jail for SSHD`**. A full configuration file is already staged at **`/etc/fail2ban/jail.d/sshd.local`**.

**Requirements:**
- Inspect the existing configuration in `/etc/fail2ban/jail.d/sshd.local` and remediate the misconfigured/drifted setting so that it enforces **`maxretry = 3`**.
- Preserve the rest of the existing file structure and verify the change before grading.
