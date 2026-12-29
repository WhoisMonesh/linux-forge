# [Staging Promotion Blocker] BIND9 DNS Zone File for legacy.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **BIND9 DNS Zone File for legacy.internal** (`NW043`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/bind/zones/db.legacy.internal`
- **Validation check:** Expects **`10.50.43.10`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/bind/zones/db.legacy.internal` in place.
- Re-verify the updated file contents and ensure no stale value remains.
