# [Staging Promotion Blocker] On-Call Incident Runbook: edge (runbook)

Release automation paused promotion for **On-Call Incident Runbook: edge (runbook)** (`SR217`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/runbooks/edge.md`
- **Validation check:** Expects **`Runbook: edge`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/runbooks/edge.md` in place.
- Re-verify the updated file contents and ensure no stale value remains.
