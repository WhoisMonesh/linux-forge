# Fail2ban Jail for Nginx Auth

Compliance scan reported a policy violation on **`Fail2ban Jail for Nginx Auth`**. A full configuration file is already staged at **`/etc/fail2ban/jail.d/nginx-auth.local`**.

**Requirements:**
- Inspect the existing configuration in `/etc/fail2ban/jail.d/nginx-auth.local` and remediate the misconfigured/drifted setting so that it enforces **`enabled = true`**.
- Preserve the rest of the existing file structure and verify the change before grading.
