# [SEV-2 Alert] tmpfiles.d Cleanup Spec: data (tmpfiles)

Automated health checks flagged **tmpfiles.d Cleanup Spec: data (tmpfiles)** (`RH213`) after a routine config audit.

- **Affected file:** `/etc/tmpfiles.d/data.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`/run/data`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/tmpfiles.d/data.conf` and remediate the faulty directive so **`/run/data`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
