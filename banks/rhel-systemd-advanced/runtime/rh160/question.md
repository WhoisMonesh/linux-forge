# Systemd .slice Cgroup: file (slice)

Configuration drift was detected during routine verification for **`Systemd .slice Cgroup: file (slice)`**. A full configuration file is already staged at **`/etc/systemd/system/app-file.slice`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/app-file.slice` and remediate the misconfigured/drifted setting so that it enforces **`Description=Slice file`**.
- Preserve the rest of the existing file structure and verify the change before grading.
