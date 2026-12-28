# Systemd .slice Cgroup: log (slice)

Configuration drift was detected during routine verification for **`Systemd .slice Cgroup: log (slice)`**. A full configuration file is already staged at **`/etc/systemd/system/app-log.slice`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/app-log.slice` and remediate the misconfigured/drifted setting so that it enforces **`Description=Slice log`**.
- Preserve the rest of the existing file structure and verify the change before grading.
