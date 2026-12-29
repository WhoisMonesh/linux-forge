# [On-Call Handoff] tmpfiles.d Cleanup Spec: ha (tmpfiles)

Previous on-call escalated **tmpfiles.d Cleanup Spec: ha (tmpfiles)** (`RH233`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/tmpfiles.d/ha.conf`
- **Goal:** Ensure **`/run/ha`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/tmpfiles.d/ha.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
