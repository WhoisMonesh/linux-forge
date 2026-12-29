# [Staging Promotion Blocker] On-Call Incident Runbook: cdn (runbook)

Release automation paused promotion for **On-Call Incident Runbook: cdn (runbook)** (`SR204`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/runbooks/cdn.md`
- **Validation check:** Expects **`Runbook: cdn`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/runbooks/cdn.md` in place.
- Re-verify the updated file contents and ensure no stale value remains.
