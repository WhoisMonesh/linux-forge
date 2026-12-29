# [On-Call Handoff] PM2 Node Cluster Config: api (pm2)

Previous on-call escalated **PM2 Node Cluster Config: api (pm2)** (`AS204`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/pm2/api.json`
- **Goal:** Ensure **`8704`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/pm2/api.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
