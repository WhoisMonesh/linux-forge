# [Staging Promotion Blocker] Azure ARM/Bicep Storage Spec for jet

Release automation paused promotion for **Azure ARM/Bicep Storage Spec for jet** (`CL218`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/azure/jet.bicep`
- **Validation check:** Expects **`stgjetlf`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/azure/jet.bicep` in place.
- Re-verify the updated file contents and ensure no stale value remains.
