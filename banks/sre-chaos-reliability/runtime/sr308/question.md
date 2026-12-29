# [Staging Promotion Blocker] DR Game-Day Checklist: map (gameday)

Release automation paused promotion for **DR Game-Day Checklist: map (gameday)** (`SR308`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/gameday/map.md`
- **Validation check:** Expects **`Game Day: map`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/gameday/map.md` in place.
- Re-verify the updated file contents and ensure no stale value remains.
