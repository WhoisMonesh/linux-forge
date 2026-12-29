# [Staging Promotion Blocker] PodChaos Experiment: bak (chaos)

Release automation paused promotion for **PodChaos Experiment: bak (chaos)** (`SR009`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/chaos/pod/bak.yaml`
- **Validation check:** Expects **`name: kill-bak`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/chaos/pod/bak.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
