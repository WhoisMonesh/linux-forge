# [Staging Promotion Blocker] On-Call Incident Runbook: cms (runbook)

Release automation paused promotion for **On-Call Incident Runbook: cms (runbook)** (`SR209`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/runbooks/cms.md`
- **Validation check:** Expects **`Runbook: cms`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/runbooks/cms.md` in place.
- Re-verify the updated file contents and ensure no stale value remains.
