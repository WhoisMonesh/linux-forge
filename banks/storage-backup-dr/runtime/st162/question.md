# [On-Call Handoff] NFS Export Definition: flag (nfs)

Previous on-call escalated **NFS Export Definition: flag (nfs)** (`ST162`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/exports.d/flag.exports`
- **Goal:** Ensure **`/srv/nfs/flag`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/exports.d/flag.exports` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
