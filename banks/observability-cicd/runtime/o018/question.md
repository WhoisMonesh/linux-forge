# [Staging Promotion Blocker] Prometheus Alert Rule: NodeLoadTooHigh

Release automation paused promotion for **Prometheus Alert Rule: NodeLoadTooHigh** (`O018`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/prometheus/alerts/NodeLoadTooHigh.yml`
- **Validation check:** Expects **`alert: NodeLoadTooHigh`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/prometheus/alerts/NodeLoadTooHigh.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
