# [Staging Promotion Blocker] Systemd .slice Cgroup: adm (slice)

Release automation paused promotion for **Systemd .slice Cgroup: adm (slice)** (`RH126`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/system/app-adm.slice`
- **Validation check:** Expects **`Description=Slice adm`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/system/app-adm.slice` in place.
- Re-verify the updated file contents and ensure no stale value remains.
