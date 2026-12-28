# Systemd .socket Unit: img (socket)

Configuration drift was detected during routine verification for **`Systemd .socket Unit: img (socket)`**. A full configuration file is already staged at **`/etc/systemd/system/sock-img.socket`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/sock-img.socket` and remediate the misconfigured/drifted setting so that it enforces **`ListenStream=9451`**.
- Preserve the rest of the existing file structure and verify the change before grading.
