# [Staging Promotion Blocker] Cloud-Init Bootstrap User-Data for core

Release automation paused promotion for **Cloud-Init Bootstrap User-Data for core** (`CL259`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/cloud-init/core.yaml`
- **Validation check:** Expects **`hostname: core-node`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/cloud-init/core.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
