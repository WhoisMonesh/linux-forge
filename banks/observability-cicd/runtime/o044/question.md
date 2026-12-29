# [Staging Promotion Blocker] Loki Log Shipper Pipeline: falco-alerts

Release automation paused promotion for **Loki Log Shipper Pipeline: falco-alerts** (`O044`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/logging/falco-alerts.yml`
- **Validation check:** Expects **`name: falco-alerts`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/logging/falco-alerts.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
