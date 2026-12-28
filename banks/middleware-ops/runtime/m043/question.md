# Author & Enable Systemd Unit agent-trace

Service **`agent-trace.service`** failed its readiness check after a deployment change on host (`middleware-ops`). A full configuration file is already staged at **`/etc/systemd/system/agent-trace.service`**.

**Requirements:**
- Inspect `/etc/systemd/system/agent-trace.service` and resolve the configuration/runtime issue.
- Reload systemd and ensure **`agent-trace.service`** is **enabled and active**.
- Preserve the rest of the existing file structure and verify the change before grading.
