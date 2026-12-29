# [On-Call Handoff] NFS Export Definition: cli (nfs)

Previous on-call escalated **NFS Export Definition: cli (nfs)** (`ST146`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/exports.d/cli.exports`
- **Goal:** Ensure **`/srv/nfs/cli`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/exports.d/cli.exports` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
