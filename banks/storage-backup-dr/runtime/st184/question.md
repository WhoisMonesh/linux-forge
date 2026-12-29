# [SEV-2 Alert] NFS Export Definition: map (nfs)

Automated health checks flagged **NFS Export Definition: map (nfs)** (`ST184`) after a routine config audit.

- **Affected file:** `/etc/exports.d/map.exports`
- **Symptom:** Service compliance verification failed because the expected setting **`/srv/nfs/map`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/exports.d/map.exports` and remediate the faulty directive so **`/srv/nfs/map`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
