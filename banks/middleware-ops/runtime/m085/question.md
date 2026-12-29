# [Staging Promotion Blocker] Daily S3 Backup Sync Cron

Release automation paused promotion for **Daily S3 Backup Sync Cron** (`M085`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/cron.d/s3-sync`
- **Validation check:** Expects **`0 5 * * * root /usr/local/bin/s3-sync.sh`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/cron.d/s3-sync` in place.
- Re-verify the updated file contents and ensure no stale value remains.
