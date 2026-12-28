# Systemd .slice Cgroup: cron (slice)

Configuration drift was detected during routine verification for **`Systemd .slice Cgroup: cron (slice)`**. A full configuration file is already staged at **`/etc/systemd/system/app-cron.slice`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/app-cron.slice` and remediate the misconfigured/drifted setting so that it enforces **`Description=Slice cron`**.
- Preserve the rest of the existing file structure and verify the change before grading.
