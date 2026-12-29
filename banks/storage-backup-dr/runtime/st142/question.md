# [SEV-2 Alert] NFS Export Definition: cdn (nfs)

Automated health checks flagged **NFS Export Definition: cdn (nfs)** (`ST142`) after a routine config audit.

- **Affected file:** `/etc/exports.d/cdn.exports`
- **Symptom:** Service compliance verification failed because the expected setting **`/srv/nfs/cdn`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/exports.d/cdn.exports` and remediate the faulty directive so **`/srv/nfs/cdn`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
