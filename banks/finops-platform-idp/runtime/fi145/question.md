# [Staging Promotion Blocker] KEDA ScaledObject: ci (keda)

Release automation paused promotion for **KEDA ScaledObject: ci (keda)** (`FI145`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/keda/ci.yaml`
- **Validation check:** Expects **`name: ci-scale`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/keda/ci.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
