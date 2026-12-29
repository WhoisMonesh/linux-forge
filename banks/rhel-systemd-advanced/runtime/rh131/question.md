# [Staging Promotion Blocker] Systemd .slice Cgroup: auth (slice)

Release automation paused promotion for **Systemd .slice Cgroup: auth (slice)** (`RH131`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/system/app-auth.slice`
- **Validation check:** Expects **`Description=Slice auth`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/system/app-auth.slice` in place.
- Re-verify the updated file contents and ensure no stale value remains.
