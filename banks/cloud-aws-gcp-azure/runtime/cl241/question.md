# [Staging Promotion Blocker] Cloud-Init Bootstrap User-Data for alpha

Release automation paused promotion for **Cloud-Init Bootstrap User-Data for alpha** (`CL241`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/cloud-init/alpha.yaml`
- **Validation check:** Expects **`hostname: alpha-node`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/cloud-init/alpha.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
