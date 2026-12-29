# [On-Call Handoff] nftables Firewall Table for legacy

Previous on-call escalated **nftables Firewall Table for legacy** (`NW283`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/nftables.d/legacy.nft`
- **Goal:** Ensure **`table inet legacy_filter`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/nftables.d/legacy.nft` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
