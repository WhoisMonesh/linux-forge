# [SEV-2 Alert] tmpfiles.d Cleanup Spec: calc (tmpfiles)

Automated health checks flagged **tmpfiles.d Cleanup Spec: calc (tmpfiles)** (`RH202`) after a routine config audit.

- **Affected file:** `/etc/tmpfiles.d/calc.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`/run/calc`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/tmpfiles.d/calc.conf` and remediate the faulty directive so **`/run/calc`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
