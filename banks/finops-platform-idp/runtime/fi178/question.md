# [Staging Promotion Blocker] KEDA ScaledObject: inv (keda)

Release automation paused promotion for **KEDA ScaledObject: inv (keda)** (`FI178`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/keda/inv.yaml`
- **Validation check:** Expects **`name: inv-scale`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/keda/inv.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
