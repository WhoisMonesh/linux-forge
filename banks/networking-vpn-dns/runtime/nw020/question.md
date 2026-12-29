# [Change Request] BIND9 DNS Zone File for crown.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-5467** requires bringing **`BIND9 DNS Zone File for crown.internal`** back into baseline compliance.

- **Target config:** `/etc/bind/zones/db.crown.internal`
- **Required state:** Must enforce **`10.50.20.10`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/bind/zones/db.crown.internal` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
