# [On-Call Handoff] NFS Export Definition: batch (nfs)

Previous on-call escalated **NFS Export Definition: batch (nfs)** (`ST134`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/exports.d/batch.exports`
- **Goal:** Ensure **`/srv/nfs/batch`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/exports.d/batch.exports` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
