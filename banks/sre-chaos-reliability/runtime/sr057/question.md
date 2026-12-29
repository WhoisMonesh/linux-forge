# [Staging Promotion Blocker] PodChaos Experiment: kiosk (chaos)

Release automation paused promotion for **PodChaos Experiment: kiosk (chaos)** (`SR057`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/chaos/pod/kiosk.yaml`
- **Validation check:** Expects **`name: kill-kiosk`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/chaos/pod/kiosk.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
