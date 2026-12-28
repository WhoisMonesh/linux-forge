# Fail2ban Recidive Ban Policy

Compliance scan reported a policy violation on **`Fail2ban Recidive Ban Policy`**. A full configuration file is already staged at **`/etc/fail2ban/jail.d/recidive.local`**.

**Requirements:**
- Inspect the existing configuration in `/etc/fail2ban/jail.d/recidive.local` and remediate the misconfigured/drifted setting so that it enforces **`bantime = 86400`**.
- Preserve the rest of the existing file structure and verify the change before grading.
