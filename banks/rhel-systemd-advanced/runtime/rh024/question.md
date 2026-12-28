# Systemd .socket Unit: core (socket)

Configuration drift was detected during routine verification for **`Systemd .socket Unit: core (socket)`**. A full configuration file is already staged at **`/etc/systemd/system/sock-core.socket`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/sock-core.socket` and remediate the misconfigured/drifted setting so that it enforces **`ListenStream=9423`**.
- Preserve the rest of the existing file structure and verify the change before grading.
