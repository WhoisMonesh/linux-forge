# [Staging Promotion Blocker] Azure ARM/Bicep Storage Spec for oasis

Release automation paused promotion for **Azure ARM/Bicep Storage Spec for oasis** (`CL235`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/azure/oasis.bicep`
- **Validation check:** Expects **`stgoasislf`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/azure/oasis.bicep` in place.
- Re-verify the updated file contents and ensure no stale value remains.
