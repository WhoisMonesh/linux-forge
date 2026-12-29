# [Staging Promotion Blocker] CoreDNS Corefile Block for onyx.local

Release automation paused promotion for **CoreDNS Corefile Block for onyx.local** (`NW116`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/coredns/conf.d/onyx.corefile`
- **Validation check:** Expects **`onyx.local:53`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/coredns/conf.d/onyx.corefile` in place.
- Re-verify the updated file contents and ensure no stale value remains.
