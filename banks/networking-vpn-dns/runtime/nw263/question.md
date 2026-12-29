# [On-Call Handoff] nftables Firewall Table for edge

Previous on-call escalated **nftables Firewall Table for edge** (`NW263`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/nftables.d/edge.nft`
- **Goal:** Ensure **`table inet edge_filter`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/nftables.d/edge.nft` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
