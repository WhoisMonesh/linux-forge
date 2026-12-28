# Systemd .path Unit: file (path)

Configuration drift was detected during routine verification for **`Systemd .path Unit: file (path)`**. A full configuration file is already staged at **`/etc/systemd/system/watch-file.path`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/watch-file.path` and remediate the misconfigured/drifted setting so that it enforces **`PathChanged=/opt/watch/file`**.
- Preserve the rest of the existing file structure and verify the change before grading.
