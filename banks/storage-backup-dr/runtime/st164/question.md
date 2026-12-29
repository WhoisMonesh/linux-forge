# [SEV-2 Alert] NFS Export Definition: form (nfs)

Automated health checks flagged **NFS Export Definition: form (nfs)** (`ST164`) after a routine config audit.

- **Affected file:** `/etc/exports.d/form.exports`
- **Symptom:** Service compliance verification failed because the expected setting **`/srv/nfs/form`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/exports.d/form.exports` and remediate the faulty directive so **`/srv/nfs/form`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
