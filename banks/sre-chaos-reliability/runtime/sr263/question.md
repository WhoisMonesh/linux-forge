# [On-Call Handoff] DR Game-Day Checklist: cache (gameday)

Previous on-call escalated **DR Game-Day Checklist: cache (gameday)** (`SR263`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/sre/gameday/cache.md`
- **Goal:** Ensure **`Game Day: cache`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/sre/gameday/cache.md` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
