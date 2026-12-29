# [Staging Promotion Blocker] DR Game-Day Checklist: cdn (gameday)

Release automation paused promotion for **DR Game-Day Checklist: cdn (gameday)** (`SR266`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/gameday/cdn.md`
- **Validation check:** Expects **`Game Day: cdn`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/gameday/cdn.md` in place.
- Re-verify the updated file contents and ensure no stale value remains.
