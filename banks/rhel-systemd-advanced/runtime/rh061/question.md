# Systemd .socket Unit: mesh (socket)

Configuration drift was detected during routine verification for **`Systemd .socket Unit: mesh (socket)`**. A full configuration file is already staged at **`/etc/systemd/system/sock-mesh.socket`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/sock-mesh.socket` and remediate the misconfigured/drifted setting so that it enforces **`ListenStream=9460`**.
- Preserve the rest of the existing file structure and verify the change before grading.
