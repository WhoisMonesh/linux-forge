# [SEV-2 Alert] NFS Export Definition: bill (nfs)

Automated health checks flagged **NFS Export Definition: bill (nfs)** (`ST135`) after a routine config audit.

- **Affected file:** `/etc/exports.d/bill.exports`
- **Symptom:** Service compliance verification failed because the expected setting **`/srv/nfs/bill`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/exports.d/bill.exports` and remediate the faulty directive so **`/srv/nfs/bill`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
