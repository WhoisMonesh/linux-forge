# [Staging Promotion Blocker] Prometheus Alert Rule: SystemdUnitFailed

Release automation paused promotion for **Prometheus Alert Rule: SystemdUnitFailed** (`O017`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/prometheus/alerts/SystemdUnitFailed.yml`
- **Validation check:** Expects **`alert: SystemdUnitFailed`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/prometheus/alerts/SystemdUnitFailed.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
