# Systemd .slice Cgroup: auto (slice)

Configuration drift was detected during routine verification for **`Systemd .slice Cgroup: auto (slice)`**. A full configuration file is already staged at **`/etc/systemd/system/app-auto.slice`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/app-auto.slice` and remediate the misconfigured/drifted setting so that it enforces **`Description=Slice auto`**.
- Preserve the rest of the existing file structure and verify the change before grading.
