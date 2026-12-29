# [On-Call Handoff] PM2 Node Cluster Config: graphql (pm2)

Previous on-call escalated **PM2 Node Cluster Config: graphql (pm2)** (`AS236`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/pm2/graphql.json`
- **Goal:** Ensure **`8736`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/pm2/graphql.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
