# Systemd .socket Unit: flow (socket)

Configuration drift was detected during routine verification for **`Systemd .socket Unit: flow (socket)`**. A full configuration file is already staged at **`/etc/systemd/system/sock-flow.socket`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/sock-flow.socket` and remediate the misconfigured/drifted setting so that it enforces **`ListenStream=9438`**.
- Preserve the rest of the existing file structure and verify the change before grading.
