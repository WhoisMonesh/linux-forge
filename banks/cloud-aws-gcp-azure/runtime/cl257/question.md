# [Staging Promotion Blocker] Cloud-Init Bootstrap User-Data for cobalt

Release automation paused promotion for **Cloud-Init Bootstrap User-Data for cobalt** (`CL257`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/cloud-init/cobalt.yaml`
- **Validation check:** Expects **`hostname: cobalt-node`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/cloud-init/cobalt.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
