# [Staging Promotion Blocker] BIND9 DNS Zone File for alpha.internal

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Release automation paused promotion for **BIND9 DNS Zone File for alpha.internal** (`NW001`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/bind/zones/db.alpha.internal`
- **Validation check:** Expects **`10.50.1.10`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/bind/zones/db.alpha.internal` in place.
- Re-verify the updated file contents and ensure no stale value remains.
