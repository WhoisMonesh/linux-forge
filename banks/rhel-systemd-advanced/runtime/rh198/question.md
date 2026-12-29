# [On-Call Handoff] tmpfiles.d Cleanup Spec: blob (tmpfiles)

Previous on-call escalated **tmpfiles.d Cleanup Spec: blob (tmpfiles)** (`RH198`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/tmpfiles.d/blob.conf`
- **Goal:** Ensure **`/run/blob`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/tmpfiles.d/blob.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
