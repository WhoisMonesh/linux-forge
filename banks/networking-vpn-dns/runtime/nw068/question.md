# [Staging Promotion Blocker] CoreDNS Corefile Block for omega.local

Release automation paused promotion for **CoreDNS Corefile Block for omega.local** (`NW068`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/coredns/conf.d/omega.corefile`
- **Validation check:** Expects **`omega.local:53`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/coredns/conf.d/omega.corefile` in place.
- Re-verify the updated file contents and ensure no stale value remains.
