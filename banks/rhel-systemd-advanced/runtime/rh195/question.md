# [SEV-2 Alert] tmpfiles.d Cleanup Spec: bak (tmpfiles)

Automated health checks flagged **tmpfiles.d Cleanup Spec: bak (tmpfiles)** (`RH195`) after a routine config audit.

- **Affected file:** `/etc/tmpfiles.d/bak.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`/run/bak`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/tmpfiles.d/bak.conf` and remediate the faulty directive so **`/run/bak`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
