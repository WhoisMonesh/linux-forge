# [Staging Promotion Blocker] Azure ARM/Bicep Storage Spec for nova

Release automation paused promotion for **Azure ARM/Bicep Storage Spec for nova** (`CL234`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/azure/nova.bicep`
- **Validation check:** Expects **`stgnovalf`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/azure/nova.bicep` in place.
- Re-verify the updated file contents and ensure no stale value remains.
