# [Staging Promotion Blocker] On-Call Incident Runbook: key (runbook)

Release automation paused promotion for **On-Call Incident Runbook: key (runbook)** (`SR242`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/runbooks/key.md`
- **Validation check:** Expects **`Runbook: key`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/runbooks/key.md` in place.
- Re-verify the updated file contents and ensure no stale value remains.
