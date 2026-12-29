# [Staging Promotion Blocker] Azure ARM/Bicep Storage Spec for frost

Release automation paused promotion for **Azure ARM/Bicep Storage Spec for frost** (`CL209`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/azure/frost.bicep`
- **Validation check:** Expects **`stgfrostlf`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/azure/frost.bicep` in place.
- Re-verify the updated file contents and ensure no stale value remains.
