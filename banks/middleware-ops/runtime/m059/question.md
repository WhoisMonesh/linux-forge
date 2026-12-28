# Author & Enable Systemd Unit svc-mailer

Service **`svc-mailer.service`** failed its readiness check after a deployment change on host (`middleware-ops`). A full configuration file is already staged at **`/etc/systemd/system/svc-mailer.service`**.

**Requirements:**
- Inspect `/etc/systemd/system/svc-mailer.service` and resolve the configuration/runtime issue.
- Reload systemd and ensure **`svc-mailer.service`** is **enabled and active**.
- Preserve the rest of the existing file structure and verify the change before grading.
