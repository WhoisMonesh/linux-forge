# Least-Privilege Docker Runtime Sudoer

Security audit flagged a non-compliant privilege policy in `/etc/sudoers.d/container-op`. A full configuration file is already staged at **`/etc/sudoers.d/container-op`**.

**Requirements:**
- Inspect the existing configuration in `/etc/sudoers.d/container-op` and remediate the misconfigured/drifted setting so that it enforces **`container-op ALL=(ALL) NOPASSWD:/usr/bin/docker`**.
- Enforce strict file permissions `0440` on `/etc/sudoers.d/container-op`.
- Preserve the rest of the existing file structure and verify the change before grading.
