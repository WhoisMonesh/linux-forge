# Author & Enable Systemd Unit worker-index

Service **`worker-index.service`** failed its readiness check after a deployment change on host (`middleware-ops`). A full configuration file is already staged at **`/etc/systemd/system/worker-index.service`**.

**Requirements:**
- Inspect `/etc/systemd/system/worker-index.service` and resolve the configuration/runtime issue.
- Reload systemd and ensure **`worker-index.service`** is **enabled and active**.
- Preserve the rest of the existing file structure and verify the change before grading.
