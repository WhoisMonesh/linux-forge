# Author & Enable Systemd Unit svc-invoice

Service **`svc-invoice.service`** failed its readiness check after a deployment change on host (`middleware-ops`). A full configuration file is already staged at **`/etc/systemd/system/svc-invoice.service`**.

**Requirements:**
- Inspect `/etc/systemd/system/svc-invoice.service` and resolve the configuration/runtime issue.
- Reload systemd and ensure **`svc-invoice.service`** is **enabled and active**.
- Preserve the rest of the existing file structure and verify the change before grading.
