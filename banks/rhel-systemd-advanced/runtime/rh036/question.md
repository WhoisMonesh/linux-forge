# Systemd .socket Unit: file (socket)

Configuration drift was detected during routine verification for **`Systemd .socket Unit: file (socket)`**. A full configuration file is already staged at **`/etc/systemd/system/sock-file.socket`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/sock-file.socket` and remediate the misconfigured/drifted setting so that it enforces **`ListenStream=9435`**.
- Preserve the rest of the existing file structure and verify the change before grading.
