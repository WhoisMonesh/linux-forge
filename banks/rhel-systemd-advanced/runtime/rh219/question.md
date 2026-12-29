# [On-Call Handoff] tmpfiles.d Cleanup Spec: evt (tmpfiles)

Previous on-call escalated **tmpfiles.d Cleanup Spec: evt (tmpfiles)** (`RH219`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/tmpfiles.d/evt.conf`
- **Goal:** Ensure **`/run/evt`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/tmpfiles.d/evt.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
