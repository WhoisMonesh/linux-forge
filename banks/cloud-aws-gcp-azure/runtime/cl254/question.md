# [Staging Promotion Blocker] Cloud-Init Bootstrap User-Data for cedar

Release automation paused promotion for **Cloud-Init Bootstrap User-Data for cedar** (`CL254`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/cloud-init/cedar.yaml`
- **Validation check:** Expects **`hostname: cedar-node`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/cloud-init/cedar.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
