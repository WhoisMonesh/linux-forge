# [Staging Promotion Blocker] CoreDNS Corefile Block for legacy.local

Release automation paused promotion for **CoreDNS Corefile Block for legacy.local** (`NW103`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/coredns/conf.d/legacy.corefile`
- **Validation check:** Expects **`legacy.local:53`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/coredns/conf.d/legacy.corefile` in place.
- Re-verify the updated file contents and ensure no stale value remains.
