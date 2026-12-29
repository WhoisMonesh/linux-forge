# [Staging Promotion Blocker] DR Game-Day Checklist: gw (gameday)

Release automation paused promotion for **DR Game-Day Checklist: gw (gameday)** (`SR294`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/gameday/gw.md`
- **Validation check:** Expects **`Game Day: gw`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/gameday/gw.md` in place.
- Re-verify the updated file contents and ensure no stale value remains.
