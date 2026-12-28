# Author & Enable Systemd Unit svc-checkout

Service **`svc-checkout.service`** failed its readiness check after a deployment change on host (`middleware-ops`). A full configuration file is already staged at **`/etc/systemd/system/svc-checkout.service`**.

**Requirements:**
- Inspect `/etc/systemd/system/svc-checkout.service` and resolve the configuration/runtime issue.
- Reload systemd and ensure **`svc-checkout.service`** is **enabled and active**.
- Preserve the rest of the existing file structure and verify the change before grading.
