# [Staging Promotion Blocker] DR Game-Day Checklist: docs (gameday)

Release automation paused promotion for **DR Game-Day Checklist: docs (gameday)** (`SR278`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/gameday/docs.md`
- **Validation check:** Expects **`Game Day: docs`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/gameday/docs.md` in place.
- Re-verify the updated file contents and ensure no stale value remains.
