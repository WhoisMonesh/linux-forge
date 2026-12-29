# [On-Call Handoff] nftables Firewall Table for apex

Previous on-call escalated **nftables Firewall Table for apex** (`NW249`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/nftables.d/apex.nft`
- **Goal:** Ensure **`table inet apex_filter`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/nftables.d/apex.nft` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
