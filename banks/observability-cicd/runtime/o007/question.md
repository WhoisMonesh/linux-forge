# [Staging Promotion Blocker] Prometheus Alert Rule: HighHTTP5xxRate

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Release automation paused promotion for **Prometheus Alert Rule: HighHTTP5xxRate** (`O007`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/prometheus/alerts/HighHTTP5xxRate.yml`
- **Validation check:** Expects **`alert: HighHTTP5xxRate`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/prometheus/alerts/HighHTTP5xxRate.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
