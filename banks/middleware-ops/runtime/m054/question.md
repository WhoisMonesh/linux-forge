# Author & Enable Systemd Unit svc-gateway

Service **`svc-gateway.service`** failed its readiness check after a deployment change on host (`middleware-ops`). A full configuration file is already staged at **`/etc/systemd/system/svc-gateway.service`**.

**Requirements:**
- Inspect `/etc/systemd/system/svc-gateway.service` and resolve the configuration/runtime issue.
- Reload systemd and ensure **`svc-gateway.service`** is **enabled and active**.
- Preserve the rest of the existing file structure and verify the change before grading.
