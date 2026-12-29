# [Change Request] BIND9 DNS Zone File for oxide.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-9920** requires bringing **`BIND9 DNS Zone File for oxide.internal`** back into baseline compliance.

- **Target config:** `/etc/bind/zones/db.oxide.internal`
- **Required state:** Must enforce **`10.50.59.10`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/bind/zones/db.oxide.internal` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
