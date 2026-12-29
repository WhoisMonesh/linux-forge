# [Staging Promotion Blocker] Systemd .slice Cgroup: map (slice)

Release automation paused promotion for **Systemd .slice Cgroup: map (slice)** (`RH184`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/system/app-map.slice`
- **Validation check:** Expects **`Description=Slice map`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/system/app-map.slice` in place.
- Re-verify the updated file contents and ensure no stale value remains.
