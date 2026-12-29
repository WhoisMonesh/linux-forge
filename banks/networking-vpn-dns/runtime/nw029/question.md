# [Staging Promotion Blocker] BIND9 DNS Zone File for frost.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **BIND9 DNS Zone File for frost.internal** (`NW029`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/bind/zones/db.frost.internal`
- **Validation check:** Expects **`10.50.29.10`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/bind/zones/db.frost.internal` in place.
- Re-verify the updated file contents and ensure no stale value remains.
