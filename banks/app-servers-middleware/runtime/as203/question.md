# [Staging Promotion Blocker] PM2 Node Cluster Config: analytics (pm2)

Release automation paused promotion for **PM2 Node Cluster Config: analytics (pm2)** (`AS203`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/pm2/analytics.json`
- **Validation check:** Expects **`8703`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/pm2/analytics.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.
