# [On-Call Handoff] tmpfiles.d Cleanup Spec: boot (tmpfiles)

Previous on-call escalated **tmpfiles.d Cleanup Spec: boot (tmpfiles)** (`RH199`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/tmpfiles.d/boot.conf`
- **Goal:** Ensure **`/run/boot`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/tmpfiles.d/boot.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
