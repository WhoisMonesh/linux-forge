# [Staging Promotion Blocker] PM2 Node Cluster Config: booking (pm2)

Release automation paused promotion for **PM2 Node Cluster Config: booking (pm2)** (`AS210`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/pm2/booking.json`
- **Validation check:** Expects **`8710`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/pm2/booking.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.
