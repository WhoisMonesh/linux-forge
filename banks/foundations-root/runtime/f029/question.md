# Least-Privilege Package Patching Sudoer

Security audit flagged a non-compliant privilege policy in `/etc/sudoers.d/pkg-updater`. A full configuration file is already staged at **`/etc/sudoers.d/pkg-updater`**.

**Requirements:**
- Inspect the existing configuration in `/etc/sudoers.d/pkg-updater` and remediate the misconfigured/drifted setting so that it enforces **`pkg-updater ALL=(ALL) NOPASSWD:/usr/bin/apt`**.
- Enforce strict file permissions `0440` on `/etc/sudoers.d/pkg-updater`.
- Preserve the rest of the existing file structure and verify the change before grading.
