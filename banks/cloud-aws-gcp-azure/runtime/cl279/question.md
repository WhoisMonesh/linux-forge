# [Staging Promotion Blocker] Cloud-Init Bootstrap User-Data for kernel

Release automation paused promotion for **Cloud-Init Bootstrap User-Data for kernel** (`CL279`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/cloud-init/kernel.yaml`
- **Validation check:** Expects **`hostname: kernel-node`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/cloud-init/kernel.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
