# [Staging Promotion Blocker] Azure ARM/Bicep Storage Spec for edge

Release automation paused promotion for **Azure ARM/Bicep Storage Spec for edge** (`CL203`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/azure/edge.bicep`
- **Validation check:** Expects **`stgedgelf`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/azure/edge.bicep` in place.
- Re-verify the updated file contents and ensure no stale value remains.
