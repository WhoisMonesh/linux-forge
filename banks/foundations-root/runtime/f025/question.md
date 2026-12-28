# Least-Privilege Nginx Restart Sudoer

Security audit flagged a non-compliant privilege policy in `/etc/sudoers.d/deploy-bot`. A full configuration file is already staged at **`/etc/sudoers.d/deploy-bot`**.

**Requirements:**
- Inspect the existing configuration in `/etc/sudoers.d/deploy-bot` and remediate the misconfigured/drifted setting so that it enforces **`deploy-bot ALL=(ALL) NOPASSWD:/usr/bin/systemctl restart nginx`**.
- Enforce strict file permissions `0440` on `/etc/sudoers.d/deploy-bot`.
- Preserve the rest of the existing file structure and verify the change before grading.
