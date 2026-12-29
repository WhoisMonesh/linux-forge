# [On-Call Handoff] nftables Firewall Table for delta

Previous on-call escalated **nftables Firewall Table for delta** (`NW244`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/nftables.d/delta.nft`
- **Goal:** Ensure **`table inet delta_filter`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/nftables.d/delta.nft` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
