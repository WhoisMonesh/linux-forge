# [Staging Promotion Blocker] nftables Firewall Table for lunar

Release automation paused promotion for **nftables Firewall Table for lunar** (`NW285`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/nftables.d/lunar.nft`
- **Validation check:** Expects **`table inet lunar_filter`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/nftables.d/lunar.nft` in place.
- Re-verify the updated file contents and ensure no stale value remains.
