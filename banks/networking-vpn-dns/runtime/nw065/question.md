# [Staging Promotion Blocker] CoreDNS Corefile Block for epsilon.local

Release automation paused promotion for **CoreDNS Corefile Block for epsilon.local** (`NW065`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/coredns/conf.d/epsilon.corefile`
- **Validation check:** Expects **`epsilon.local:53`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/coredns/conf.d/epsilon.corefile` in place.
- Re-verify the updated file contents and ensure no stale value remains.
