# Cap Systemd Journal Disk Usage

Configuration drift was detected during routine verification for **`Cap Systemd Journal Disk Usage`**. A full configuration file is already staged at **`/etc/systemd/journald.conf.d/size.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/systemd/journald.conf.d/size.conf` and remediate the misconfigured/drifted setting so that it enforces **`SystemMaxUse=500M`**.
- Preserve the rest of the existing file structure and verify the change before grading.
