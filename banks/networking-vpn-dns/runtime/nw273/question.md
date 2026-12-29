# [Staging Promotion Blocker] nftables Firewall Table for harbor

Release automation paused promotion for **nftables Firewall Table for harbor** (`NW273`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/nftables.d/harbor.nft`
- **Validation check:** Expects **`table inet harbor_filter`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/nftables.d/harbor.nft` in place.
- Re-verify the updated file contents and ensure no stale value remains.
