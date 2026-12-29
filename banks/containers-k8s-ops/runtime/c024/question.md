# [Change Request] Non-Root Dockerfile for minio-obj

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-5305** requires bringing **`Non-Root Dockerfile for minio-obj`** back into baseline compliance.

- **Target config:** `/opt/dockerfiles/minio-obj/Dockerfile`
- **Required state:** Must enforce **`FROM minio/minio:latest`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/dockerfiles/minio-obj/Dockerfile` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
