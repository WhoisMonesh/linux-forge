# [Staging Promotion Blocker] KEDA ScaledObject: git (keda)

Release automation paused promotion for **KEDA ScaledObject: git (keda)** (`FI167`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/keda/git.yaml`
- **Validation check:** Expects **`name: git-scale`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/keda/git.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
