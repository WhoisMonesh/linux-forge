# [Staging Promotion Blocker] tmpfiles.d Cleanup Spec: cli (tmpfiles)

Release automation paused promotion for **tmpfiles.d Cleanup Spec: cli (tmpfiles)** (`RH208`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/tmpfiles.d/cli.conf`
- **Validation check:** Expects **`/run/cli`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/tmpfiles.d/cli.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
