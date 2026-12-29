# [SEV-2 Alert] DR Game-Day Checklist: idx (gameday)

Automated health checks flagged **DR Game-Day Checklist: idx (gameday)** (`SR299`) after a routine config audit.

- **Affected file:** `/opt/sre/gameday/idx.md`
- **Symptom:** Service compliance verification failed because the expected setting **`Game Day: idx`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/gameday/idx.md` and remediate the faulty directive so **`Game Day: idx`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
