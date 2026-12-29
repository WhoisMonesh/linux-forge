# [On-Call Handoff] nftables Firewall Table for origin

Previous on-call escalated **nftables Firewall Table for origin** (`NW298`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/nftables.d/origin.nft`
- **Goal:** Ensure **`table inet origin_filter`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/nftables.d/origin.nft` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
