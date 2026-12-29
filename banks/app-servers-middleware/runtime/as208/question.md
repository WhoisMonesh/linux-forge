# [Staging Promotion Blocker] PM2 Node Cluster Config: billing (pm2)

Release automation paused promotion for **PM2 Node Cluster Config: billing (pm2)** (`AS208`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/pm2/billing.json`
- **Validation check:** Expects **`8708`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/pm2/billing.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.
