# [Staging Promotion Blocker] Systemd .slice Cgroup: bus (slice)

Release automation paused promotion for **Systemd .slice Cgroup: bus (slice)** (`RH138`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/system/app-bus.slice`
- **Validation check:** Expects **`Description=Slice bus`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/system/app-bus.slice` in place.
- Re-verify the updated file contents and ensure no stale value remains.
