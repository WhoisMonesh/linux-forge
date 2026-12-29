# [Staging Promotion Blocker] Cloud-Init Bootstrap User-Data for fiber

Release automation paused promotion for **Cloud-Init Bootstrap User-Data for fiber** (`CL266`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/cloud-init/fiber.yaml`
- **Validation check:** Expects **`hostname: fiber-node`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/cloud-init/fiber.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
