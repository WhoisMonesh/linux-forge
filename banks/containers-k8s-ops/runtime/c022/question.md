# [Change Request] Non-Root Dockerfile for vector-log

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-7945** requires bringing **`Non-Root Dockerfile for vector-log`** back into baseline compliance.

- **Target config:** `/opt/dockerfiles/vector-log/Dockerfile`
- **Required state:** Must enforce **`FROM timberio/vector:0.41`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/dockerfiles/vector-log/Dockerfile` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
