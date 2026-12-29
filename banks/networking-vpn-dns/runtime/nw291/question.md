# [Staging Promotion Blocker] nftables Firewall Table for nexus

Release automation paused promotion for **nftables Firewall Table for nexus** (`NW291`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/nftables.d/nexus.nft`
- **Validation check:** Expects **`table inet nexus_filter`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/nftables.d/nexus.nft` in place.
- Re-verify the updated file contents and ensure no stale value remains.
