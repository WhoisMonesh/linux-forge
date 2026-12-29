# [Staging Promotion Blocker] DR Game-Day Checklist: hr (gameday)

Release automation paused promotion for **DR Game-Day Checklist: hr (gameday)** (`SR297`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/gameday/hr.md`
- **Validation check:** Expects **`Game Day: hr`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/gameday/hr.md` in place.
- Re-verify the updated file contents and ensure no stale value remains.
