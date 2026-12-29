# [Staging Promotion Blocker] Cloud-Init Bootstrap User-Data for nimbus

Release automation paused promotion for **Cloud-Init Bootstrap User-Data for nimbus** (`CL292`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/cloud-init/nimbus.yaml`
- **Validation check:** Expects **`hostname: nimbus-node`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/cloud-init/nimbus.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
