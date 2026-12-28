# Author & Enable Systemd Unit daemon-search

Service **`daemon-search.service`** failed its readiness check after a deployment change on host (`middleware-ops`). A full configuration file is already staged at **`/etc/systemd/system/daemon-search.service`**.

**Requirements:**
- Inspect `/etc/systemd/system/daemon-search.service` and resolve the configuration/runtime issue.
- Reload systemd and ensure **`daemon-search.service`** is **enabled and active**.
- Preserve the rest of the existing file structure and verify the change before grading.
