# [Staging Promotion Blocker] On-Call Incident Runbook: flow (runbook)

Release automation paused promotion for **On-Call Incident Runbook: flow (runbook)** (`SR225`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/runbooks/flow.md`
- **Validation check:** Expects **`Runbook: flow`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/runbooks/flow.md` in place.
- Re-verify the updated file contents and ensure no stale value remains.
