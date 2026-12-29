# [SEV-2 Alert] tmpfiles.d Cleanup Spec: fw (tmpfiles)

Automated health checks flagged **tmpfiles.d Cleanup Spec: fw (tmpfiles)** (`RH227`) after a routine config audit.

- **Affected file:** `/etc/tmpfiles.d/fw.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`/run/fw`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/tmpfiles.d/fw.conf` and remediate the faulty directive so **`/run/fw`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
