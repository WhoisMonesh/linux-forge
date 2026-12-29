# [Staging Promotion Blocker] PM2 Node Cluster Config: docs (pm2)

Release automation paused promotion for **PM2 Node Cluster Config: docs (pm2)** (`AS221`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/pm2/docs.json`
- **Validation check:** Expects **`8721`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/pm2/docs.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.
