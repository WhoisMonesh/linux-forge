# [Staging Promotion Blocker] Systemd .slice Cgroup: blob (slice)

Release automation paused promotion for **Systemd .slice Cgroup: blob (slice)** (`RH136`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/system/app-blob.slice`
- **Validation check:** Expects **`Description=Slice blob`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/system/app-blob.slice` in place.
- Re-verify the updated file contents and ensure no stale value remains.
