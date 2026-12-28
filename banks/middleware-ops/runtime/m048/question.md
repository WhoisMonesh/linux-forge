# Author & Enable Systemd Unit daemon-webhook

Service **`daemon-webhook.service`** failed its readiness check after a deployment change on host (`middleware-ops`). A full configuration file is already staged at **`/etc/systemd/system/daemon-webhook.service`**.

**Requirements:**
- Inspect `/etc/systemd/system/daemon-webhook.service` and resolve the configuration/runtime issue.
- Reload systemd and ensure **`daemon-webhook.service`** is **enabled and active**.
- Preserve the rest of the existing file structure and verify the change before grading.
