# Least-Privilege TLS Rotation Sudoer

Security audit flagged a non-compliant privilege policy in `/etc/sudoers.d/tls-renew`. A full configuration file is already staged at **`/etc/sudoers.d/tls-renew`**.

**Requirements:**
- Inspect the existing configuration in `/etc/sudoers.d/tls-renew` and remediate the misconfigured/drifted setting so that it enforces **`tls-renew ALL=(ALL) NOPASSWD:/usr/bin/openssl`**.
- Enforce strict file permissions `0440` on `/etc/sudoers.d/tls-renew`.
- Preserve the rest of the existing file structure and verify the change before grading.
