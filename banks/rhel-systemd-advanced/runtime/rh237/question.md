# [SEV-2 Alert] tmpfiles.d Cleanup Spec: idx (tmpfiles)

Automated health checks flagged **tmpfiles.d Cleanup Spec: idx (tmpfiles)** (`RH237`) after a routine config audit.

- **Affected file:** `/etc/tmpfiles.d/idx.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`/run/idx`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/tmpfiles.d/idx.conf` and remediate the faulty directive so **`/run/idx`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
