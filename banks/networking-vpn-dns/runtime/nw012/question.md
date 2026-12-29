# [Change Request] BIND9 DNS Zone File for bridge.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-6544** requires bringing **`BIND9 DNS Zone File for bridge.internal`** back into baseline compliance.

- **Target config:** `/etc/bind/zones/db.bridge.internal`
- **Required state:** Must enforce **`10.50.12.10`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/bind/zones/db.bridge.internal` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
