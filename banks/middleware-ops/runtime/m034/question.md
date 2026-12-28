# Author & Enable Systemd Unit worker-sync

Service **`worker-sync.service`** failed its readiness check after a deployment change on host (`middleware-ops`). A full configuration file is already staged at **`/etc/systemd/system/worker-sync.service`**.

**Requirements:**
- Inspect `/etc/systemd/system/worker-sync.service` and resolve the configuration/runtime issue.
- Reload systemd and ensure **`worker-sync.service`** is **enabled and active**.
- Preserve the rest of the existing file structure and verify the change before grading.
