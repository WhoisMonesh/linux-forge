# [Staging Promotion Blocker] 10-Minute Disk Threshold Cron

Release automation paused promotion for **10-Minute Disk Threshold Cron** (`M087`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/cron.d/disk-watch`
- **Validation check:** Expects **`*/10 * * * * root /usr/local/bin/disk-watch.sh`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/cron.d/disk-watch` in place.
- Re-verify the updated file contents and ensure no stale value remains.
