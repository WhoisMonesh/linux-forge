# [On-Call Handoff] nftables Firewall Table for core

Previous on-call escalated **nftables Firewall Table for core** (`NW259`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/nftables.d/core.nft`
- **Goal:** Ensure **`table inet core_filter`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/nftables.d/core.nft` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
