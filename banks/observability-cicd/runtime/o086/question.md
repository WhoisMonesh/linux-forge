# [SEV-2 Alert] Define SRE SLO Document: tls-renewal-lead

Automated health checks flagged **Define SRE SLO Document: tls-renewal-lead** (`O086`) after a routine config audit.

- **Affected file:** `/opt/sre/slos/tls-renewal-lead.md`
- **Symptom:** Service compliance verification failed because the expected setting **`30d`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/slos/tls-renewal-lead.md` and remediate the faulty directive so **`30d`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
