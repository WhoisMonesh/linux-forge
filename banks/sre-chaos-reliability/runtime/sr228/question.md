# [Staging Promotion Blocker] On-Call Incident Runbook: geo (runbook)

Release automation paused promotion for **On-Call Incident Runbook: geo (runbook)** (`SR228`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/runbooks/geo.md`
- **Validation check:** Expects **`Runbook: geo`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/runbooks/geo.md` in place.
- Re-verify the updated file contents and ensure no stale value remains.
