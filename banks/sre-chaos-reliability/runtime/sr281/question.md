# [SEV-2 Alert] DR Game-Day Checklist: evt (gameday)

Automated health checks flagged **DR Game-Day Checklist: evt (gameday)** (`SR281`) after a routine config audit.

- **Affected file:** `/opt/sre/gameday/evt.md`
- **Symptom:** Service compliance verification failed because the expected setting **`Game Day: evt`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/gameday/evt.md` and remediate the faulty directive so **`Game Day: evt`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
