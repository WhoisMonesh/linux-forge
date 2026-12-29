# Non-Root Dockerfile for haproxy-lb

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Traffic monitoring reported degraded or misrouted responses for **`Non-Root Dockerfile for haproxy-lb`**. A full configuration file is already staged at **`/opt/dockerfiles/haproxy-lb/Dockerfile`**.

**Requirements:**
- Inspect the existing configuration in `/opt/dockerfiles/haproxy-lb/Dockerfile` and remediate the misconfigured/drifted setting so that it enforces **`FROM haproxy:3.0-alpine`**.
- Preserve the rest of the existing file structure and verify the change before grading.
