# [Staging Promotion Blocker] CoreDNS Corefile Block for bridge.local

Release automation paused promotion for **CoreDNS Corefile Block for bridge.local** (`NW072`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/coredns/conf.d/bridge.corefile`
- **Validation check:** Expects **`bridge.local:53`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/coredns/conf.d/bridge.corefile` in place.
- Re-verify the updated file contents and ensure no stale value remains.
