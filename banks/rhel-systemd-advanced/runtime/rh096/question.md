# Systemd .path Unit: exp (path)

Configuration drift was detected during routine verification for **`Systemd .path Unit: exp (path)`**. A full configuration file is already staged at **`/etc/systemd/system/watch-exp.path`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/watch-exp.path` and remediate the misconfigured/drifted setting so that it enforces **`PathChanged=/opt/watch/exp`**.
- Preserve the rest of the existing file structure and verify the change before grading.
