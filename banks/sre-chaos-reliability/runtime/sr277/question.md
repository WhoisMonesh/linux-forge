# [Staging Promotion Blocker] DR Game-Day Checklist: dns (gameday)

Release automation paused promotion for **DR Game-Day Checklist: dns (gameday)** (`SR277`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/gameday/dns.md`
- **Validation check:** Expects **`Game Day: dns`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/gameday/dns.md` in place.
- Re-verify the updated file contents and ensure no stale value remains.
