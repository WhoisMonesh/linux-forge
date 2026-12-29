# [Staging Promotion Blocker] Cloud-Init Bootstrap User-Data for atlas

Release automation paused promotion for **Cloud-Init Bootstrap User-Data for atlas** (`CL250`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/cloud-init/atlas.yaml`
- **Validation check:** Expects **`hostname: atlas-node`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/cloud-init/atlas.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
