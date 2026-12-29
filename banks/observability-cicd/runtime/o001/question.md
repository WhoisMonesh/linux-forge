# [Staging Promotion Blocker] Prometheus Alert Rule: HighCPUUsage

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Release automation paused promotion for **Prometheus Alert Rule: HighCPUUsage** (`O001`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/prometheus/alerts/HighCPUUsage.yml`
- **Validation check:** Expects **`alert: HighCPUUsage`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/prometheus/alerts/HighCPUUsage.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
