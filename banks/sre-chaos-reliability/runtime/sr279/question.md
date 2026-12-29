# [Staging Promotion Blocker] DR Game-Day Checklist: edge (gameday)

Release automation paused promotion for **DR Game-Day Checklist: edge (gameday)** (`SR279`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/gameday/edge.md`
- **Validation check:** Expects **`Game Day: edge`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/gameday/edge.md` in place.
- Re-verify the updated file contents and ensure no stale value remains.
