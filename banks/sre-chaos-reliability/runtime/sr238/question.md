# [Staging Promotion Blocker] On-Call Incident Runbook: img (runbook)

Release automation paused promotion for **On-Call Incident Runbook: img (runbook)** (`SR238`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/runbooks/img.md`
- **Validation check:** Expects **`Runbook: img`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/runbooks/img.md` in place.
- Re-verify the updated file contents and ensure no stale value remains.
