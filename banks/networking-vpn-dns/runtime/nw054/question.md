# [Staging Promotion Blocker] BIND9 DNS Zone File for nova.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **BIND9 DNS Zone File for nova.internal** (`NW054`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/bind/zones/db.nova.internal`
- **Validation check:** Expects **`10.50.54.10`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/bind/zones/db.nova.internal` in place.
- Re-verify the updated file contents and ensure no stale value remains.
