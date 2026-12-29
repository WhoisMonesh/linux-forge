# [Staging Promotion Blocker] Prometheus Alert Rule: NginxDown

Release automation paused promotion for **Prometheus Alert Rule: NginxDown** (`O013`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/prometheus/alerts/NginxDown.yml`
- **Validation check:** Expects **`alert: NginxDown`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/prometheus/alerts/NginxDown.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
