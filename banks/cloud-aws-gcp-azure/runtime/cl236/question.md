# [Staging Promotion Blocker] Azure ARM/Bicep Storage Spec for onyx

Release automation paused promotion for **Azure ARM/Bicep Storage Spec for onyx** (`CL236`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/azure/onyx.bicep`
- **Validation check:** Expects **`stgonyxlf`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/azure/onyx.bicep` in place.
- Re-verify the updated file contents and ensure no stale value remains.
