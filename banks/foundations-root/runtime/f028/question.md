# Least-Privilege UFW Firewall Sudoer

Security audit flagged a non-compliant privilege policy in `/etc/sudoers.d/fw-operator`. A full configuration file is already staged at **`/etc/sudoers.d/fw-operator`**.

**Requirements:**
- Inspect the existing configuration in `/etc/sudoers.d/fw-operator` and remediate the misconfigured/drifted setting so that it enforces **`fw-operator ALL=(ALL) NOPASSWD:/usr/sbin/ufw`**.
- Enforce strict file permissions `0440` on `/etc/sudoers.d/fw-operator`.
- Preserve the rest of the existing file structure and verify the change before grading.
