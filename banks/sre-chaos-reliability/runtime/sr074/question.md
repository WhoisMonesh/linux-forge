# [On-Call Handoff] k6 Performance Script: blob (k6)

Previous on-call escalated **k6 Performance Script: blob (k6)** (`SR074`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/loadtest/k6/blob.js`
- **Goal:** Ensure **`http://localhost/blob`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/loadtest/k6/blob.js` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
