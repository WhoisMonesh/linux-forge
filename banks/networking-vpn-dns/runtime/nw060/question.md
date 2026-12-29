# [Change Request] BIND9 DNS Zone File for peak.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-6794** requires bringing **`BIND9 DNS Zone File for peak.internal`** back into baseline compliance.

- **Target config:** `/etc/bind/zones/db.peak.internal`
- **Required state:** Must enforce **`10.50.60.10`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/bind/zones/db.peak.internal` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
