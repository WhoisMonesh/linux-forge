# Systemd .slice Cgroup: app (slice)

Configuration drift was detected during routine verification for **`Systemd .slice Cgroup: app (slice)`**. A full configuration file is already staged at **`/etc/systemd/system/app-app.slice`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/app-app.slice` and remediate the misconfigured/drifted setting so that it enforces **`Description=Slice app`**.
- Preserve the rest of the existing file structure and verify the change before grading.
