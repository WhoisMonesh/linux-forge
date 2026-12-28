# Systemd .socket Unit: cache (socket)

Configuration drift was detected during routine verification for **`Systemd .socket Unit: cache (socket)`**. A full configuration file is already staged at **`/etc/systemd/system/sock-cache.socket`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/sock-cache.socket` and remediate the misconfigured/drifted setting so that it enforces **`ListenStream=9414`**.
- Preserve the rest of the existing file structure and verify the change before grading.
