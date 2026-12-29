# [Staging Promotion Blocker] Systemd .slice Cgroup: grpc (slice)

Release automation paused promotion for **Systemd .slice Cgroup: grpc (slice)** (`RH169`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/system/app-grpc.slice`
- **Validation check:** Expects **`Description=Slice grpc`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/system/app-grpc.slice` in place.
- Re-verify the updated file contents and ensure no stale value remains.
