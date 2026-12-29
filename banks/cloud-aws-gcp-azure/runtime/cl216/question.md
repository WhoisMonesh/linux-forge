# [Staging Promotion Blocker] Azure ARM/Bicep Storage Spec for iron

Release automation paused promotion for **Azure ARM/Bicep Storage Spec for iron** (`CL216`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/azure/iron.bicep`
- **Validation check:** Expects **`stgironlf`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/azure/iron.bicep` in place.
- Re-verify the updated file contents and ensure no stale value remains.
