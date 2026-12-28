# Systemd .socket Unit: api (socket)

Configuration drift was detected during routine verification for **`Systemd .socket Unit: api (socket)`**. A full configuration file is already staged at **`/etc/systemd/system/sock-api.socket`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/sock-api.socket` and remediate the misconfigured/drifted setting so that it enforces **`ListenStream=9403`**.
- Preserve the rest of the existing file structure and verify the change before grading.
