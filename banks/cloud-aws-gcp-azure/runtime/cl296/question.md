# [Staging Promotion Blocker] Cloud-Init Bootstrap User-Data for onyx

Release automation paused promotion for **Cloud-Init Bootstrap User-Data for onyx** (`CL296`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/cloud-init/onyx.yaml`
- **Validation check:** Expects **`hostname: onyx-node`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/cloud-init/onyx.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
