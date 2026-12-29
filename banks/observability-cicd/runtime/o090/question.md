# [SEV-2 Alert] Define SRE SLO Document: change-fail-rate

Automated health checks flagged **Define SRE SLO Document: change-fail-rate** (`O090`) after a routine config audit.

- **Affected file:** `/opt/sre/slos/change-fail-rate.md`
- **Symptom:** Service compliance verification failed because the expected setting **`5%`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/slos/change-fail-rate.md` and remediate the faulty directive so **`5%`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
