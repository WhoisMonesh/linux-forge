# Least-Privilege Journalctl Read-Only Sudoer

Security audit flagged a non-compliant privilege policy in `/etc/sudoers.d/log-reader`. A full configuration file is already staged at **`/etc/sudoers.d/log-reader`**.

**Requirements:**
- Inspect the existing configuration in `/etc/sudoers.d/log-reader` and remediate the misconfigured/drifted setting so that it enforces **`log-reader ALL=(ALL) NOPASSWD:/usr/bin/journalctl`**.
- Enforce strict file permissions `0440` on `/etc/sudoers.d/log-reader`.
- Preserve the rest of the existing file structure and verify the change before grading.
