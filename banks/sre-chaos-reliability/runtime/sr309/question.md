# [SEV-2 Alert] DR Game-Day Checklist: mesh (gameday)

Automated health checks flagged **DR Game-Day Checklist: mesh (gameday)** (`SR309`) after a routine config audit.

- **Affected file:** `/opt/sre/gameday/mesh.md`
- **Symptom:** Service compliance verification failed because the expected setting **`Game Day: mesh`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/gameday/mesh.md` and remediate the faulty directive so **`Game Day: mesh`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
