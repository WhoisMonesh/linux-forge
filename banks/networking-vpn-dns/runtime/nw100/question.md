# [Staging Promotion Blocker] CoreDNS Corefile Block for kite.local

Release automation paused promotion for **CoreDNS Corefile Block for kite.local** (`NW100`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/coredns/conf.d/kite.corefile`
- **Validation check:** Expects **`kite.local:53`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/coredns/conf.d/kite.corefile` in place.
- Re-verify the updated file contents and ensure no stale value remains.
