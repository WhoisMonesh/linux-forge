# [Staging Promotion Blocker] Cloud-Init Bootstrap User-Data for lattice

Release automation paused promotion for **Cloud-Init Bootstrap User-Data for lattice** (`CL282`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/cloud-init/lattice.yaml`
- **Validation check:** Expects **`hostname: lattice-node`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/cloud-init/lattice.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
