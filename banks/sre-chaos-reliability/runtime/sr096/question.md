# [On-Call Handoff] k6 Performance Script: exp (k6)

Previous on-call escalated **k6 Performance Script: exp (k6)** (`SR096`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/loadtest/k6/exp.js`
- **Goal:** Ensure **`http://localhost/exp`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/loadtest/k6/exp.js` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
