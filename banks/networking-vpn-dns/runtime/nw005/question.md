# [On-Call Handoff] BIND9 DNS Zone File for epsilon.internal

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Previous on-call escalated **BIND9 DNS Zone File for epsilon.internal** (`NW005`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/bind/zones/db.epsilon.internal`
- **Goal:** Ensure **`10.50.5.10`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/bind/zones/db.epsilon.internal` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
