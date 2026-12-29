# [Staging Promotion Blocker] nftables Firewall Table for jet

Release automation paused promotion for **nftables Firewall Table for jet** (`NW278`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/nftables.d/jet.nft`
- **Validation check:** Expects **`table inet jet_filter`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/nftables.d/jet.nft` in place.
- Re-verify the updated file contents and ensure no stale value remains.
