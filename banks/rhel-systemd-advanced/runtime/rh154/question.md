# [Staging Promotion Blocker] Systemd .slice Cgroup: docs (slice)

Release automation paused promotion for **Systemd .slice Cgroup: docs (slice)** (`RH154`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/system/app-docs.slice`
- **Validation check:** Expects **`Description=Slice docs`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/system/app-docs.slice` in place.
- Re-verify the updated file contents and ensure no stale value remains.
