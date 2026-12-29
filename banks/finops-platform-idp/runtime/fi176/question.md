# [Staging Promotion Blocker] KEDA ScaledObject: img (keda)

Release automation paused promotion for **KEDA ScaledObject: img (keda)** (`FI176`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/keda/img.yaml`
- **Validation check:** Expects **`name: img-scale`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/keda/img.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
