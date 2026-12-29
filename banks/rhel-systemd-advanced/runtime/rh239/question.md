# [On-Call Handoff] tmpfiles.d Cleanup Spec: ing (tmpfiles)

Previous on-call escalated **tmpfiles.d Cleanup Spec: ing (tmpfiles)** (`RH239`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/tmpfiles.d/ing.conf`
- **Goal:** Ensure **`/run/ing`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/tmpfiles.d/ing.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
