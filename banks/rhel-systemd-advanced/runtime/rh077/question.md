# Systemd .path Unit: cache (path)

Configuration drift was detected during routine verification for **`Systemd .path Unit: cache (path)`**. A full configuration file is already staged at **`/etc/systemd/system/watch-cache.path`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/watch-cache.path` and remediate the misconfigured/drifted setting so that it enforces **`PathChanged=/opt/watch/cache`**.
- Preserve the rest of the existing file structure and verify the change before grading.
