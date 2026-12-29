# [Staging Promotion Blocker] Azure ARM/Bicep Storage Spec for delta

Release automation paused promotion for **Azure ARM/Bicep Storage Spec for delta** (`CL184`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/azure/delta.bicep`
- **Validation check:** Expects **`stgdeltalf`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/azure/delta.bicep` in place.
- Re-verify the updated file contents and ensure no stale value remains.
