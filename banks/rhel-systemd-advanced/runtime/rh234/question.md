# [On-Call Handoff] tmpfiles.d Cleanup Spec: hook (tmpfiles)

Previous on-call escalated **tmpfiles.d Cleanup Spec: hook (tmpfiles)** (`RH234`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/tmpfiles.d/hook.conf`
- **Goal:** Ensure **`/run/hook`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/tmpfiles.d/hook.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
