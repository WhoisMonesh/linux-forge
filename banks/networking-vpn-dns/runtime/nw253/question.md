# [On-Call Handoff] nftables Firewall Table for carbon

Previous on-call escalated **nftables Firewall Table for carbon** (`NW253`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/nftables.d/carbon.nft`
- **Goal:** Ensure **`table inet carbon_filter`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/nftables.d/carbon.nft` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
