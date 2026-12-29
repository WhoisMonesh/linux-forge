# [Staging Promotion Blocker] Prometheus Alert Rule: InodeExhaustion

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Release automation paused promotion for **Prometheus Alert Rule: InodeExhaustion** (`O004`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/prometheus/alerts/InodeExhaustion.yml`
- **Validation check:** Expects **`alert: InodeExhaustion`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/prometheus/alerts/InodeExhaustion.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
