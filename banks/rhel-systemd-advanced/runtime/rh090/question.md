# Systemd .path Unit: db (path)

Configuration drift was detected during routine verification for **`Systemd .path Unit: db (path)`**. A full configuration file is already staged at **`/etc/systemd/system/watch-db.path`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/watch-db.path` and remediate the misconfigured/drifted setting so that it enforces **`PathChanged=/opt/watch/db`**.
- Preserve the rest of the existing file structure and verify the change before grading.
