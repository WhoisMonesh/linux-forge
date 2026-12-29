# [On-Call Handoff] NFS Export Definition: docs (nfs)

Previous on-call escalated **NFS Export Definition: docs (nfs)** (`ST154`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/exports.d/docs.exports`
- **Goal:** Ensure **`/srv/nfs/docs`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/exports.d/docs.exports` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
