# [Staging Promotion Blocker] nftables Firewall Table for matrix

Release automation paused promotion for **nftables Firewall Table for matrix** (`NW286`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/nftables.d/matrix.nft`
- **Validation check:** Expects **`table inet matrix_filter`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/nftables.d/matrix.nft` in place.
- Re-verify the updated file contents and ensure no stale value remains.
