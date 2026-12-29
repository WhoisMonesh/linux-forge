# [On-Call Handoff] tmpfiles.d Cleanup Spec: api (tmpfiles)

Previous on-call escalated **tmpfiles.d Cleanup Spec: api (tmpfiles)** (`RH190`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/tmpfiles.d/api.conf`
- **Goal:** Ensure **`/run/api`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/tmpfiles.d/api.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
