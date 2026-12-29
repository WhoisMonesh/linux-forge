# [Staging Promotion Blocker] Systemd .slice Cgroup: ha (slice)

Release automation paused promotion for **Systemd .slice Cgroup: ha (slice)** (`RH171`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/system/app-ha.slice`
- **Validation check:** Expects **`Description=Slice ha`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/system/app-ha.slice` in place.
- Re-verify the updated file contents and ensure no stale value remains.
