# [SEV-2 Alert] NFS Export Definition: bak (nfs)

Automated health checks flagged **NFS Export Definition: bak (nfs)** (`ST133`) after a routine config audit.

- **Affected file:** `/etc/exports.d/bak.exports`
- **Symptom:** Service compliance verification failed because the expected setting **`/srv/nfs/bak`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/exports.d/bak.exports` and remediate the faulty directive so **`/srv/nfs/bak`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
