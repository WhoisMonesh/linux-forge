# [Staging Promotion Blocker] Systemd .slice Cgroup: gql (slice)

Release automation paused promotion for **Systemd .slice Cgroup: gql (slice)** (`RH168`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/systemd/system/app-gql.slice`
- **Validation check:** Expects **`Description=Slice gql`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/systemd/system/app-gql.slice` in place.
- Re-verify the updated file contents and ensure no stale value remains.
