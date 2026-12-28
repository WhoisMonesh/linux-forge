# Systemd .slice Cgroup: kiosk (slice)

Configuration drift was detected during routine verification for **`Systemd .slice Cgroup: kiosk (slice)`**. A full configuration file is already staged at **`/etc/systemd/system/app-kiosk.slice`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/app-kiosk.slice` and remediate the misconfigured/drifted setting so that it enforces **`Description=Slice kiosk`**.
- Preserve the rest of the existing file structure and verify the change before grading.
