# [SEV-2 Alert] NFS Export Definition: data (nfs)

Automated health checks flagged **NFS Export Definition: data (nfs)** (`ST151`) after a routine config audit.

- **Affected file:** `/etc/exports.d/data.exports`
- **Symptom:** Service compliance verification failed because the expected setting **`/srv/nfs/data`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/exports.d/data.exports` and remediate the faulty directive so **`/srv/nfs/data`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
