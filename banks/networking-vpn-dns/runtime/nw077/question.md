# [Staging Promotion Blocker] CoreDNS Corefile Block for cobalt.local

Release automation paused promotion for **CoreDNS Corefile Block for cobalt.local** (`NW077`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/coredns/conf.d/cobalt.corefile`
- **Validation check:** Expects **`cobalt.local:53`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/coredns/conf.d/cobalt.corefile` in place.
- Re-verify the updated file contents and ensure no stale value remains.
