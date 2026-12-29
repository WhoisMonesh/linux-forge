# Non-Root Dockerfile for nginx-static

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Traffic monitoring reported degraded or misrouted responses for **`Non-Root Dockerfile for nginx-static`**. A full configuration file is already staged at **`/opt/dockerfiles/nginx-static/Dockerfile`**.

**Requirements:**
- Inspect the existing configuration in `/opt/dockerfiles/nginx-static/Dockerfile` and remediate the misconfigured/drifted setting so that it enforces **`FROM nginx:1.27-alpine`**.
- Preserve the rest of the existing file structure and verify the change before grading.
