# [Staging Promotion Blocker] CoreDNS Corefile Block for crown.local

Release automation paused promotion for **CoreDNS Corefile Block for crown.local** (`NW080`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/coredns/conf.d/crown.corefile`
- **Validation check:** Expects **`crown.local:53`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/coredns/conf.d/crown.corefile` in place.
- Re-verify the updated file contents and ensure no stale value remains.
