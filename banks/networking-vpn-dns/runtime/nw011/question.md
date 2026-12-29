# [On-Call Handoff] BIND9 DNS Zone File for beacon.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Previous on-call escalated **BIND9 DNS Zone File for beacon.internal** (`NW011`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/bind/zones/db.beacon.internal`
- **Goal:** Ensure **`10.50.11.10`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/bind/zones/db.beacon.internal` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
