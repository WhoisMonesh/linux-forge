# [Staging Promotion Blocker] Crossplane Resource Claim: arch (xplane)

Release automation paused promotion for **Crossplane Resource Claim: arch (xplane)** (`FI068`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/crossplane/arch.yaml`
- **Validation check:** Expects **`name: arch-db`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/crossplane/arch.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
