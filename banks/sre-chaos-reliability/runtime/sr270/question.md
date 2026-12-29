# [SEV-2 Alert] DR Game-Day Checklist: cli (gameday)

Automated health checks flagged **DR Game-Day Checklist: cli (gameday)** (`SR270`) after a routine config audit.

- **Affected file:** `/opt/sre/gameday/cli.md`
- **Symptom:** Service compliance verification failed because the expected setting **`Game Day: cli`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/gameday/cli.md` and remediate the faulty directive so **`Game Day: cli`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
