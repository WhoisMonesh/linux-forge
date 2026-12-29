# [Staging Promotion Blocker] On-Call Incident Runbook: fin (runbook)

Release automation paused promotion for **On-Call Incident Runbook: fin (runbook)** (`SR223`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/runbooks/fin.md`
- **Validation check:** Expects **`Runbook: fin`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/runbooks/fin.md` in place.
- Re-verify the updated file contents and ensure no stale value remains.
