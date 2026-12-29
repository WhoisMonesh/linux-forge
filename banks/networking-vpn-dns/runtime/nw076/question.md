# [Staging Promotion Blocker] CoreDNS Corefile Block for cloud.local

Release automation paused promotion for **CoreDNS Corefile Block for cloud.local** (`NW076`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/coredns/conf.d/cloud.corefile`
- **Validation check:** Expects **`cloud.local:53`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/coredns/conf.d/cloud.corefile` in place.
- Re-verify the updated file contents and ensure no stale value remains.
