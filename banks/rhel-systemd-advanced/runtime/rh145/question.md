# [Staging Promotion Blocker] Systemd .slice Cgroup: ci (slice)

Release automation paused promotion for **Systemd .slice Cgroup: ci (slice)** (`RH145`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/system/app-ci.slice`
- **Validation check:** Expects **`Description=Slice ci`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/system/app-ci.slice` in place.
- Re-verify the updated file contents and ensure no stale value remains.
