# Systemd .socket Unit: etl (socket)

Configuration drift was detected during routine verification for **`Systemd .socket Unit: etl (socket)`**. A full configuration file is already staged at **`/etc/systemd/system/sock-etl.socket`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/sock-etl.socket` and remediate the misconfigured/drifted setting so that it enforces **`ListenStream=9431`**.
- Preserve the rest of the existing file structure and verify the change before grading.
