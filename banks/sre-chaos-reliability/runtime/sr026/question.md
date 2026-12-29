# [Staging Promotion Blocker] PodChaos Experiment: cron (chaos)

Release automation paused promotion for **PodChaos Experiment: cron (chaos)** (`SR026`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/chaos/pod/cron.yaml`
- **Validation check:** Expects **`name: kill-cron`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/chaos/pod/cron.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
