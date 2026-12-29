# [SEV-2 Alert] tmpfiles.d Cleanup Spec: core (tmpfiles)

Automated health checks flagged **tmpfiles.d Cleanup Spec: core (tmpfiles)** (`RH210`) after a routine config audit.

- **Affected file:** `/etc/tmpfiles.d/core.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`/run/core`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/tmpfiles.d/core.conf` and remediate the faulty directive so **`/run/core`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
