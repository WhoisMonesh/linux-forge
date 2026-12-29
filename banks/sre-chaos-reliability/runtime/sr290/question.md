# [SEV-2 Alert] DR Game-Day Checklist: geo (gameday)

Automated health checks flagged **DR Game-Day Checklist: geo (gameday)** (`SR290`) after a routine config audit.

- **Affected file:** `/opt/sre/gameday/geo.md`
- **Symptom:** Service compliance verification failed because the expected setting **`Game Day: geo`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/gameday/geo.md` and remediate the faulty directive so **`Game Day: geo`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
