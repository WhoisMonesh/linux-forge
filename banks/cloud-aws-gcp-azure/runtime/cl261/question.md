# [Staging Promotion Blocker] Cloud-Init Bootstrap User-Data for drift

Release automation paused promotion for **Cloud-Init Bootstrap User-Data for drift** (`CL261`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/cloud-init/drift.yaml`
- **Validation check:** Expects **`hostname: drift-node`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/cloud-init/drift.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
