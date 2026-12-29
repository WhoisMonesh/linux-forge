# [Staging Promotion Blocker] Systemd .slice Cgroup: app (slice)

Release automation paused promotion for **Systemd .slice Cgroup: app (slice)** (`RH129`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/system/app-app.slice`
- **Validation check:** Expects **`Description=Slice app`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/system/app-app.slice` in place.
- Re-verify the updated file contents and ensure no stale value remains.
