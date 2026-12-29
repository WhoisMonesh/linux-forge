# [Staging Promotion Blocker] tmpfiles.d Cleanup Spec: iam (tmpfiles)

Release automation paused promotion for **tmpfiles.d Cleanup Spec: iam (tmpfiles)** (`RH236`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/tmpfiles.d/iam.conf`
- **Validation check:** Expects **`/run/iam`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/tmpfiles.d/iam.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
