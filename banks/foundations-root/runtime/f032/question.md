# Least-Privilege DNS Diagnostics Sudoer

Security audit flagged a non-compliant privilege policy in `/etc/sudoers.d/dns-mgr`. A full configuration file is already staged at **`/etc/sudoers.d/dns-mgr`**.

**Requirements:**
- Inspect the existing configuration in `/etc/sudoers.d/dns-mgr` and remediate the misconfigured/drifted setting so that it enforces **`dns-mgr ALL=(ALL) NOPASSWD:/usr/bin/dig`**.
- Enforce strict file permissions `0440` on `/etc/sudoers.d/dns-mgr`.
- Preserve the rest of the existing file structure and verify the change before grading.
