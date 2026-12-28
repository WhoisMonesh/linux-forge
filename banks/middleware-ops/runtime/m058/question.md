# Author & Enable Systemd Unit svc-geoip

Service **`svc-geoip.service`** failed its readiness check after a deployment change on host (`middleware-ops`). A full configuration file is already staged at **`/etc/systemd/system/svc-geoip.service`**.

**Requirements:**
- Inspect `/etc/systemd/system/svc-geoip.service` and resolve the configuration/runtime issue.
- Reload systemd and ensure **`svc-geoip.service`** is **enabled and active**.
- Preserve the rest of the existing file structure and verify the change before grading.
