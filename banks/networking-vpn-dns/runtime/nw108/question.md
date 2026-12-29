# [Staging Promotion Blocker] CoreDNS Corefile Block for mercury.local

Release automation paused promotion for **CoreDNS Corefile Block for mercury.local** (`NW108`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/coredns/conf.d/mercury.corefile`
- **Validation check:** Expects **`mercury.local:53`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/coredns/conf.d/mercury.corefile` in place.
- Re-verify the updated file contents and ensure no stale value remains.
