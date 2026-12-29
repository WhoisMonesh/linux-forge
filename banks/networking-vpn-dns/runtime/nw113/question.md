# [Staging Promotion Blocker] CoreDNS Corefile Block for node.local

Release automation paused promotion for **CoreDNS Corefile Block for node.local** (`NW113`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/coredns/conf.d/node.corefile`
- **Validation check:** Expects **`node.local:53`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/coredns/conf.d/node.corefile` in place.
- Re-verify the updated file contents and ensure no stale value remains.
