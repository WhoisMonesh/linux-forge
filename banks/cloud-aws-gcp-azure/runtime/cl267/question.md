# [Staging Promotion Blocker] Cloud-Init Bootstrap User-Data for flare

Release automation paused promotion for **Cloud-Init Bootstrap User-Data for flare** (`CL267`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/cloud-init/flare.yaml`
- **Validation check:** Expects **`hostname: flare-node`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/cloud-init/flare.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
