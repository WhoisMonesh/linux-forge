# [Staging Promotion Blocker] Weekly Patch Report Cron

Release automation paused promotion for **Weekly Patch Report Cron** (`M093`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/cron.d/apt-report`
- **Validation check:** Expects **`0 3 * * 1 root /usr/local/bin/apt-report.sh`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/cron.d/apt-report` in place.
- Re-verify the updated file contents and ensure no stale value remains.
