# [Change Request] Non-Root Dockerfile for rust-gw

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Production change ticket **CR-3806** requires bringing **`Non-Root Dockerfile for rust-gw`** back into baseline compliance.

- **Target config:** `/opt/dockerfiles/rust-gw/Dockerfile`
- **Required state:** Must enforce **`FROM rust:1.82-alpine`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/dockerfiles/rust-gw/Dockerfile` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
