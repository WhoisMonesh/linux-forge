# [On-Call Handoff] NFS Export Definition: meta (nfs)

Previous on-call escalated **NFS Export Definition: meta (nfs)** (`ST186`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/exports.d/meta.exports`
- **Goal:** Ensure **`/srv/nfs/meta`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/exports.d/meta.exports` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
