# Systemd .path Unit: fw (path)

Configuration drift was detected during routine verification for **`Systemd .path Unit: fw (path)`**. A full configuration file is already staged at **`/etc/systemd/system/watch-fw.path`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/watch-fw.path` and remediate the misconfigured/drifted setting so that it enforces **`PathChanged=/opt/watch/fw`**.
- Preserve the rest of the existing file structure and verify the change before grading.
