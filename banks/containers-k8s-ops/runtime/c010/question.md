# [Change Request] Non-Root Dockerfile for fluentbit

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Production change ticket **CR-3159** requires bringing **`Non-Root Dockerfile for fluentbit`** back into baseline compliance.

- **Target config:** `/opt/dockerfiles/fluentbit/Dockerfile`
- **Required state:** Must enforce **`FROM fluent/fluent-bit:3.1`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/dockerfiles/fluentbit/Dockerfile` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
