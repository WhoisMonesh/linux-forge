# [Staging Promotion Blocker] Systemd .slice Cgroup: flow (slice)

Release automation paused promotion for **Systemd .slice Cgroup: flow (slice)** (`RH163`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/system/app-flow.slice`
- **Validation check:** Expects **`Description=Slice flow`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/system/app-flow.slice` in place.
- Re-verify the updated file contents and ensure no stale value remains.
