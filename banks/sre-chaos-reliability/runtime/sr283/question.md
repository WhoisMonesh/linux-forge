# [Staging Promotion Blocker] DR Game-Day Checklist: fed (gameday)

Release automation paused promotion for **DR Game-Day Checklist: fed (gameday)** (`SR283`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/gameday/fed.md`
- **Validation check:** Expects **`Game Day: fed`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/gameday/fed.md` in place.
- Re-verify the updated file contents and ensure no stale value remains.
