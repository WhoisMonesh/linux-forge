# Systemd .socket Unit: app (socket)

Configuration drift was detected during routine verification for **`Systemd .socket Unit: app (socket)`**. A full configuration file is already staged at **`/etc/systemd/system/sock-app.socket`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/sock-app.socket` and remediate the misconfigured/drifted setting so that it enforces **`ListenStream=9404`**.
- Preserve the rest of the existing file structure and verify the change before grading.
