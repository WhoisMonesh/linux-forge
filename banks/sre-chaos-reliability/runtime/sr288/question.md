# [SEV-2 Alert] DR Game-Day Checklist: form (gameday)

Automated health checks flagged **DR Game-Day Checklist: form (gameday)** (`SR288`) after a routine config audit.

- **Affected file:** `/opt/sre/gameday/form.md`
- **Symptom:** Service compliance verification failed because the expected setting **`Game Day: form`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/gameday/form.md` and remediate the faulty directive so **`Game Day: form`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
