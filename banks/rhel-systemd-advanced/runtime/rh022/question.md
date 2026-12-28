# Systemd .socket Unit: cli (socket)

Configuration drift was detected during routine verification for **`Systemd .socket Unit: cli (socket)`**. A full configuration file is already staged at **`/etc/systemd/system/sock-cli.socket`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/sock-cli.socket` and remediate the misconfigured/drifted setting so that it enforces **`ListenStream=9421`**.
- Preserve the rest of the existing file structure and verify the change before grading.
