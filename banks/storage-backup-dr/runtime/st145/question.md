# [SEV-2 Alert] NFS Export Definition: ci (nfs)

Automated health checks flagged **NFS Export Definition: ci (nfs)** (`ST145`) after a routine config audit.

- **Affected file:** `/etc/exports.d/ci.exports`
- **Symptom:** Service compliance verification failed because the expected setting **`/srv/nfs/ci`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/exports.d/ci.exports` and remediate the faulty directive so **`/srv/nfs/ci`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
