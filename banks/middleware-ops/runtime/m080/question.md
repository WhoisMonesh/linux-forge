# [Staging Promotion Blocker] Set 14-Day Journald Retention

Release automation paused promotion for **Set 14-Day Journald Retention** (`M080`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/journald.conf.d/retention.conf`
- **Validation check:** Expects **`MaxRetentionSec=14day`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/journald.conf.d/retention.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.
