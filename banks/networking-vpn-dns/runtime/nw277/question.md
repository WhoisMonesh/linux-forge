# [On-Call Handoff] nftables Firewall Table for jade

Previous on-call escalated **nftables Firewall Table for jade** (`NW277`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/nftables.d/jade.nft`
- **Goal:** Ensure **`table inet jade_filter`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/nftables.d/jade.nft` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
