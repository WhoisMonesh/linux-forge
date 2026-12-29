# [Change Request] Non-Root Dockerfile for node-web

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Production change ticket **CR-6109** requires bringing **`Non-Root Dockerfile for node-web`** back into baseline compliance.

- **Target config:** `/opt/dockerfiles/node-web/Dockerfile`
- **Required state:** Must enforce **`FROM node:22-alpine`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/dockerfiles/node-web/Dockerfile` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
