# [Staging Promotion Blocker] Azure ARM/Bicep Storage Spec for kernel

Release automation paused promotion for **Azure ARM/Bicep Storage Spec for kernel** (`CL219`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/azure/kernel.bicep`
- **Validation check:** Expects **`stgkernellf`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/azure/kernel.bicep` in place.
- Re-verify the updated file contents and ensure no stale value remains.
