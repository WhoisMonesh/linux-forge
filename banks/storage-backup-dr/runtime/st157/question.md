# [On-Call Handoff] NFS Export Definition: evt (nfs)

Previous on-call escalated **NFS Export Definition: evt (nfs)** (`ST157`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/exports.d/evt.exports`
- **Goal:** Ensure **`/srv/nfs/evt`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/exports.d/evt.exports` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
