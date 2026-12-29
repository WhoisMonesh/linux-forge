# [SEV-2 Alert] tmpfiles.d Cleanup Spec: cdn (tmpfiles)

Automated health checks flagged **tmpfiles.d Cleanup Spec: cdn (tmpfiles)** (`RH204`) after a routine config audit.

- **Affected file:** `/etc/tmpfiles.d/cdn.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`/run/cdn`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/tmpfiles.d/cdn.conf` and remediate the faulty directive so **`/run/cdn`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
