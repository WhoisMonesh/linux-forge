# Systemd .socket Unit: batch (socket)

Configuration drift was detected during routine verification for **`Systemd .socket Unit: batch (socket)`**. A full configuration file is already staged at **`/etc/systemd/system/sock-batch.socket`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/sock-batch.socket` and remediate the misconfigured/drifted setting so that it enforces **`ListenStream=9409`**.
- Preserve the rest of the existing file structure and verify the change before grading.
