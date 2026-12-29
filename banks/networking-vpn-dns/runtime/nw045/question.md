# [Change Request] BIND9 DNS Zone File for lunar.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-9135** requires bringing **`BIND9 DNS Zone File for lunar.internal`** back into baseline compliance.

- **Target config:** `/etc/bind/zones/db.lunar.internal`
- **Required state:** Must enforce **`10.50.45.10`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/bind/zones/db.lunar.internal` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
