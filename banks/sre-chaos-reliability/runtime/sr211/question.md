# [Staging Promotion Blocker] On-Call Incident Runbook: crm (runbook)

Release automation paused promotion for **On-Call Incident Runbook: crm (runbook)** (`SR211`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/runbooks/crm.md`
- **Validation check:** Expects **`Runbook: crm`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/runbooks/crm.md` in place.
- Re-verify the updated file contents and ensure no stale value remains.
