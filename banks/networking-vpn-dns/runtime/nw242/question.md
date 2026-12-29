# [On-Call Handoff] nftables Firewall Table for beta

Previous on-call escalated **nftables Firewall Table for beta** (`NW242`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/nftables.d/beta.nft`
- **Goal:** Ensure **`table inet beta_filter`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/nftables.d/beta.nft` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
