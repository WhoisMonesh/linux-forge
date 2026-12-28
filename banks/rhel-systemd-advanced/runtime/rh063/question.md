# Systemd .path Unit: acct (path)

Configuration drift was detected during routine verification for **`Systemd .path Unit: acct (path)`**. A full configuration file is already staged at **`/etc/systemd/system/watch-acct.path`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/watch-acct.path` and remediate the misconfigured/drifted setting so that it enforces **`PathChanged=/opt/watch/acct`**.
- Preserve the rest of the existing file structure and verify the change before grading.
