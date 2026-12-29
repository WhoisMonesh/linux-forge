# [On-Call Handoff] nftables Firewall Table for cloud

Previous on-call escalated **nftables Firewall Table for cloud** (`NW256`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/nftables.d/cloud.nft`
- **Goal:** Ensure **`table inet cloud_filter`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/nftables.d/cloud.nft` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
