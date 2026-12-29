# [SEV-2 Alert] DR Game-Day Checklist: hook (gameday)

Automated health checks flagged **DR Game-Day Checklist: hook (gameday)** (`SR296`) after a routine config audit.

- **Affected file:** `/opt/sre/gameday/hook.md`
- **Symptom:** Service compliance verification failed because the expected setting **`Game Day: hook`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/gameday/hook.md` and remediate the faulty directive so **`Game Day: hook`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
