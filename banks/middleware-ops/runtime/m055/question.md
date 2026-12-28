# Author & Enable Systemd Unit svc-scheduler

Service **`svc-scheduler.service`** failed its readiness check after a deployment change on host (`middleware-ops`). A full configuration file is already staged at **`/etc/systemd/system/svc-scheduler.service`**.

**Requirements:**
- Inspect `/etc/systemd/system/svc-scheduler.service` and resolve the configuration/runtime issue.
- Reload systemd and ensure **`svc-scheduler.service`** is **enabled and active**.
- Preserve the rest of the existing file structure and verify the change before grading.
