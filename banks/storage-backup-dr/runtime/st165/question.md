# [On-Call Handoff] NFS Export Definition: fw (nfs)

Previous on-call escalated **NFS Export Definition: fw (nfs)** (`ST165`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/exports.d/fw.exports`
- **Goal:** Ensure **`/srv/nfs/fw`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/exports.d/fw.exports` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
