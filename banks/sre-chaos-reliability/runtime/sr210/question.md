# [Staging Promotion Blocker] On-Call Incident Runbook: core (runbook)

Release automation paused promotion for **On-Call Incident Runbook: core (runbook)** (`SR210`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/runbooks/core.md`
- **Validation check:** Expects **`Runbook: core`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/runbooks/core.md` in place.
- Re-verify the updated file contents and ensure no stale value remains.
