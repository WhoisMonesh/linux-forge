# [Staging Promotion Blocker] KEDA ScaledObject: flag (keda)

Release automation paused promotion for **KEDA ScaledObject: flag (keda)** (`FI162`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/keda/flag.yaml`
- **Validation check:** Expects **`name: flag-scale`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/keda/flag.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
