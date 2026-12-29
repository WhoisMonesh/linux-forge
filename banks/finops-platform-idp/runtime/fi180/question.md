# [Staging Promotion Blocker] KEDA ScaledObject: key (keda)

Release automation paused promotion for **KEDA ScaledObject: key (keda)** (`FI180`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/keda/key.yaml`
- **Validation check:** Expects **`name: key-scale`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/keda/key.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
