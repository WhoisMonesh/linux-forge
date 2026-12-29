# [Staging Promotion Blocker] DR Game-Day Checklist: calc (gameday)

Release automation paused promotion for **DR Game-Day Checklist: calc (gameday)** (`SR264`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/gameday/calc.md`
- **Validation check:** Expects **`Game Day: calc`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/gameday/calc.md` in place.
- Re-verify the updated file contents and ensure no stale value remains.
