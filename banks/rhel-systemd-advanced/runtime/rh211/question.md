# [SEV-2 Alert] tmpfiles.d Cleanup Spec: crm (tmpfiles)

Automated health checks flagged **tmpfiles.d Cleanup Spec: crm (tmpfiles)** (`RH211`) after a routine config audit.

- **Affected file:** `/etc/tmpfiles.d/crm.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`/run/crm`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/tmpfiles.d/crm.conf` and remediate the faulty directive so **`/run/crm`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
