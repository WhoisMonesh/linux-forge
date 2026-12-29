# [Staging Promotion Blocker] nftables Firewall Table for helix

Release automation paused promotion for **nftables Firewall Table for helix** (`NW274`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/nftables.d/helix.nft`
- **Validation check:** Expects **`table inet helix_filter`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/nftables.d/helix.nft` in place.
- Re-verify the updated file contents and ensure no stale value remains.
