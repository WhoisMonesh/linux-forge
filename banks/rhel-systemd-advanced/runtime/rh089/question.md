# Systemd .path Unit: data (path)

Configuration drift was detected during routine verification for **`Systemd .path Unit: data (path)`**. A full configuration file is already staged at **`/etc/systemd/system/watch-data.path`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/watch-data.path` and remediate the misconfigured/drifted setting so that it enforces **`PathChanged=/opt/watch/data`**.
- Preserve the rest of the existing file structure and verify the change before grading.
