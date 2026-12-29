# [Change Request] Non-Root Dockerfile for busybox-init

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-2495** requires bringing **`Non-Root Dockerfile for busybox-init`** back into baseline compliance.

- **Target config:** `/opt/dockerfiles/busybox-init/Dockerfile`
- **Required state:** Must enforce **`FROM busybox:1.37`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/dockerfiles/busybox-init/Dockerfile` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
