# [SEV-2 Alert] DR Game-Day Checklist: api (gameday)

Automated health checks flagged **DR Game-Day Checklist: api (gameday)** (`SR252`) after a routine config audit.

- **Affected file:** `/opt/sre/gameday/api.md`
- **Symptom:** Service compliance verification failed because the expected setting **`Game Day: api`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/gameday/api.md` and remediate the faulty directive so **`Game Day: api`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
