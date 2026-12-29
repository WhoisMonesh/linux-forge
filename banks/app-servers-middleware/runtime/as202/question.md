# [Staging Promotion Blocker] PM2 Node Cluster Config: admin (pm2)

Release automation paused promotion for **PM2 Node Cluster Config: admin (pm2)** (`AS202`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/pm2/admin.json`
- **Validation check:** Expects **`8702`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/pm2/admin.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.
