# [Staging Promotion Blocker] PodChaos Experiment: file (chaos)

Release automation paused promotion for **PodChaos Experiment: file (chaos)** (`SR036`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/chaos/pod/file.yaml`
- **Validation check:** Expects **`name: kill-file`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/chaos/pod/file.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
