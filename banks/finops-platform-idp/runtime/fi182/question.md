# [Staging Promotion Blocker] KEDA ScaledObject: log (keda)

Release automation paused promotion for **KEDA ScaledObject: log (keda)** (`FI182`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/keda/log.yaml`
- **Validation check:** Expects **`name: log-scale`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/keda/log.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
