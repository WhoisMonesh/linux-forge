# [Staging Promotion Blocker] KEDA ScaledObject: bak (keda)

Release automation paused promotion for **KEDA ScaledObject: bak (keda)** (`FI133`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/keda/bak.yaml`
- **Validation check:** Expects **`name: bak-scale`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/keda/bak.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
