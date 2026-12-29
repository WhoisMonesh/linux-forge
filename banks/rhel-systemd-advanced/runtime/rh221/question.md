# [SEV-2 Alert] tmpfiles.d Cleanup Spec: fed (tmpfiles)

Automated health checks flagged **tmpfiles.d Cleanup Spec: fed (tmpfiles)** (`RH221`) after a routine config audit.

- **Affected file:** `/etc/tmpfiles.d/fed.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`/run/fed`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/tmpfiles.d/fed.conf` and remediate the faulty directive so **`/run/fed`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
