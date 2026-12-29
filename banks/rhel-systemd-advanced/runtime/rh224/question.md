# [SEV-2 Alert] tmpfiles.d Cleanup Spec: flag (tmpfiles)

Automated health checks flagged **tmpfiles.d Cleanup Spec: flag (tmpfiles)** (`RH224`) after a routine config audit.

- **Affected file:** `/etc/tmpfiles.d/flag.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`/run/flag`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/tmpfiles.d/flag.conf` and remediate the faulty directive so **`/run/flag`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
