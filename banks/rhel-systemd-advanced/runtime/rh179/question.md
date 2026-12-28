# Systemd .slice Cgroup: job (slice)

Configuration drift was detected during routine verification for **`Systemd .slice Cgroup: job (slice)`**. A full configuration file is already staged at **`/etc/systemd/system/app-job.slice`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/system/app-job.slice` and remediate the misconfigured/drifted setting so that it enforces **`Description=Slice job`**.
- Preserve the rest of the existing file structure and verify the change before grading.
