# [Staging Promotion Blocker] BIND9 DNS Zone File for matrix.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **BIND9 DNS Zone File for matrix.internal** (`NW046`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/bind/zones/db.matrix.internal`
- **Validation check:** Expects **`10.50.46.10`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/bind/zones/db.matrix.internal` in place.
- Re-verify the updated file contents and ensure no stale value remains.
