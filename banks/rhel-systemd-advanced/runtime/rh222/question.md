# [On-Call Handoff] tmpfiles.d Cleanup Spec: file (tmpfiles)

Previous on-call escalated **tmpfiles.d Cleanup Spec: file (tmpfiles)** (`RH222`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/tmpfiles.d/file.conf`
- **Goal:** Ensure **`/run/file`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/tmpfiles.d/file.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
