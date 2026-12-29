# [On-Call Handoff] BIND9 DNS Zone File for nimbus.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Previous on-call escalated **BIND9 DNS Zone File for nimbus.internal** (`NW052`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/bind/zones/db.nimbus.internal`
- **Goal:** Ensure **`10.50.52.10`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/bind/zones/db.nimbus.internal` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
