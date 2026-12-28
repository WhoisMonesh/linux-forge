# Systemd .path Unit: git (path)

Configuration drift was detected during routine verification for **`Systemd .path Unit: git (path)`**. A full configuration file is already staged at **`/etc/systemd/system/watch-git.path`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/watch-git.path` and remediate the misconfigured/drifted setting so that it enforces **`PathChanged=/opt/watch/git`**.
- Preserve the rest of the existing file structure and verify the change before grading.
