# Author & Enable Systemd Unit daemon-cache

Service **`daemon-cache.service`** failed its readiness check after a deployment change on host (`middleware-ops`). A full configuration file is already staged at **`/etc/systemd/system/daemon-cache.service`**.

**Requirements:**
- Inspect `/etc/systemd/system/daemon-cache.service` and resolve the configuration/runtime issue.
- Reload systemd and ensure **`daemon-cache.service`** is **enabled and active**.
- Preserve the rest of the existing file structure and verify the change before grading.
