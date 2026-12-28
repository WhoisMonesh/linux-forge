# Systemd .socket Unit: acct (socket)

Configuration drift was detected during routine verification for **`Systemd .socket Unit: acct (socket)`**. A full configuration file is already staged at **`/etc/systemd/system/sock-acct.socket`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/sock-acct.socket` and remediate the misconfigured/drifted setting so that it enforces **`ListenStream=9400`**.
- Preserve the rest of the existing file structure and verify the change before grading.
