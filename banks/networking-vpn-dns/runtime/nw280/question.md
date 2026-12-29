# [On-Call Handoff] nftables Firewall Table for kite

Previous on-call escalated **nftables Firewall Table for kite** (`NW280`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/nftables.d/kite.nft`
- **Goal:** Ensure **`table inet kite_filter`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/nftables.d/kite.nft` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
