# [On-Call Handoff] NFS Export Definition: bus (nfs)

Previous on-call escalated **NFS Export Definition: bus (nfs)** (`ST138`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/exports.d/bus.exports`
- **Goal:** Ensure **`/srv/nfs/bus`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/exports.d/bus.exports` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
