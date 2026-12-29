# [Staging Promotion Blocker] On-Call Incident Runbook: bus (runbook)

Release automation paused promotion for **On-Call Incident Runbook: bus (runbook)** (`SR200`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/runbooks/bus.md`
- **Validation check:** Expects **`Runbook: bus`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/runbooks/bus.md` in place.
- Re-verify the updated file contents and ensure no stale value remains.
