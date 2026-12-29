# [Staging Promotion Blocker] KEDA ScaledObject: form (keda)

Release automation paused promotion for **KEDA ScaledObject: form (keda)** (`FI164`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/keda/form.yaml`
- **Validation check:** Expects **`name: form-scale`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/keda/form.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
