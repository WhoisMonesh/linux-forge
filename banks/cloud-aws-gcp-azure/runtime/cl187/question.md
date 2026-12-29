# [Staging Promotion Blocker] Azure ARM/Bicep Storage Spec for theta

Release automation paused promotion for **Azure ARM/Bicep Storage Spec for theta** (`CL187`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/azure/theta.bicep`
- **Validation check:** Expects **`stgthetalf`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/azure/theta.bicep` in place.
- Re-verify the updated file contents and ensure no stale value remains.
