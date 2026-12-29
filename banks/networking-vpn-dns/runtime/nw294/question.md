# [Staging Promotion Blocker] nftables Firewall Table for nova

Release automation paused promotion for **nftables Firewall Table for nova** (`NW294`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/nftables.d/nova.nft`
- **Validation check:** Expects **`table inet nova_filter`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/nftables.d/nova.nft` in place.
- Re-verify the updated file contents and ensure no stale value remains.
