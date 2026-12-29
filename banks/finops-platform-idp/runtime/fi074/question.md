# [Staging Promotion Blocker] Crossplane Resource Claim: blob (xplane)

Release automation paused promotion for **Crossplane Resource Claim: blob (xplane)** (`FI074`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/crossplane/blob.yaml`
- **Validation check:** Expects **`name: blob-db`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/crossplane/blob.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
