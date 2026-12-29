# [On-Call Handoff] k6 Performance Script: git (k6)

Previous on-call escalated **k6 Performance Script: git (k6)** (`SR105`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/loadtest/k6/git.js`
- **Goal:** Ensure **`http://localhost/git`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/loadtest/k6/git.js` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
