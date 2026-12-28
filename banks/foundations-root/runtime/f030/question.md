# Least-Privilege LVM Extend Sudoer

Security audit flagged a non-compliant privilege policy in `/etc/sudoers.d/storage-op`. A full configuration file is already staged at **`/etc/sudoers.d/storage-op`**.

**Requirements:**
- Inspect the existing configuration in `/etc/sudoers.d/storage-op` and remediate the misconfigured/drifted setting so that it enforces **`storage-op ALL=(ALL) NOPASSWD:/usr/sbin/lvextend`**.
- Enforce strict file permissions `0440` on `/etc/sudoers.d/storage-op`.
- Preserve the rest of the existing file structure and verify the change before grading.
