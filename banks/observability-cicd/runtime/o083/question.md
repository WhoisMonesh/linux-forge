# [SEV-2 Alert] Define SRE SLO Document: backup-rto

Automated health checks flagged **Define SRE SLO Document: backup-rto** (`O083`) after a routine config audit.

- **Affected file:** `/opt/sre/slos/backup-rto.md`
- **Symptom:** Service compliance verification failed because the expected setting **`30m`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/slos/backup-rto.md` and remediate the faulty directive so **`30m`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
