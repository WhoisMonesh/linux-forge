# [On-Call Handoff] tmpfiles.d Cleanup Spec: app (tmpfiles)

Previous on-call escalated **tmpfiles.d Cleanup Spec: app (tmpfiles)** (`RH191`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/tmpfiles.d/app.conf`
- **Goal:** Ensure **`/run/app`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/tmpfiles.d/app.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
