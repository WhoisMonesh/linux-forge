# [Staging Promotion Blocker] On-Call Incident Runbook: flag (runbook)

Release automation paused promotion for **On-Call Incident Runbook: flag (runbook)** (`SR224`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/runbooks/flag.md`
- **Validation check:** Expects **`Runbook: flag`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/runbooks/flag.md` in place.
- Re-verify the updated file contents and ensure no stale value remains.
