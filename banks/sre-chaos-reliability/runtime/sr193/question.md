# [Staging Promotion Blocker] On-Call Incident Runbook: auth (runbook)

Release automation paused promotion for **On-Call Incident Runbook: auth (runbook)** (`SR193`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/runbooks/auth.md`
- **Validation check:** Expects **`Runbook: auth`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/runbooks/auth.md` in place.
- Re-verify the updated file contents and ensure no stale value remains.
