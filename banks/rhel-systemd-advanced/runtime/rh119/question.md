# Systemd .path Unit: kiosk (path)

Configuration drift was detected during routine verification for **`Systemd .path Unit: kiosk (path)`**. A full configuration file is already staged at **`/etc/systemd/system/watch-kiosk.path`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/watch-kiosk.path` and remediate the misconfigured/drifted setting so that it enforces **`PathChanged=/opt/watch/kiosk`**.
- Preserve the rest of the existing file structure and verify the change before grading.
