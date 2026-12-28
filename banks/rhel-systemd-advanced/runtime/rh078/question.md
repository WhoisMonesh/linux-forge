# Systemd .path Unit: calc (path)

Configuration drift was detected during routine verification for **`Systemd .path Unit: calc (path)`**. A full configuration file is already staged at **`/etc/systemd/system/watch-calc.path`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/watch-calc.path` and remediate the misconfigured/drifted setting so that it enforces **`PathChanged=/opt/watch/calc`**.
- Preserve the rest of the existing file structure and verify the change before grading.
