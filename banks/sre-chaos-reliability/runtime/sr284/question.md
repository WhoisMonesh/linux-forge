# [Staging Promotion Blocker] DR Game-Day Checklist: file (gameday)

Release automation paused promotion for **DR Game-Day Checklist: file (gameday)** (`SR284`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/gameday/file.md`
- **Validation check:** Expects **`Game Day: file`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/gameday/file.md` in place.
- Re-verify the updated file contents and ensure no stale value remains.
