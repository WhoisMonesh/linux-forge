# [Staging Promotion Blocker] nftables Firewall Table for iron

Release automation paused promotion for **nftables Firewall Table for iron** (`NW276`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/nftables.d/iron.nft`
- **Validation check:** Expects **`table inet iron_filter`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/nftables.d/iron.nft` in place.
- Re-verify the updated file contents and ensure no stale value remains.
