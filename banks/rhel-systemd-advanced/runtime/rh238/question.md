# [On-Call Handoff] tmpfiles.d Cleanup Spec: img (tmpfiles)

Previous on-call escalated **tmpfiles.d Cleanup Spec: img (tmpfiles)** (`RH238`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/tmpfiles.d/img.conf`
- **Goal:** Ensure **`/run/img`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/tmpfiles.d/img.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
