# [Change Request] BIND9 DNS Zone File for beta.internal

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Production change ticket **CR-3378** requires bringing **`BIND9 DNS Zone File for beta.internal`** back into baseline compliance.

- **Target config:** `/etc/bind/zones/db.beta.internal`
- **Required state:** Must enforce **`10.50.2.10`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/bind/zones/db.beta.internal` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
