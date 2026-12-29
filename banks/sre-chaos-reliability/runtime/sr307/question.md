# [Staging Promotion Blocker] DR Game-Day Checklist: mail (gameday)

Release automation paused promotion for **DR Game-Day Checklist: mail (gameday)** (`SR307`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/gameday/mail.md`
- **Validation check:** Expects **`Game Day: mail`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/gameday/mail.md` in place.
- Re-verify the updated file contents and ensure no stale value remains.
