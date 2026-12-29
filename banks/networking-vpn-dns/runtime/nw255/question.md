# [On-Call Handoff] nftables Firewall Table for cipher

Previous on-call escalated **nftables Firewall Table for cipher** (`NW255`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/nftables.d/cipher.nft`
- **Goal:** Ensure **`table inet cipher_filter`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/nftables.d/cipher.nft` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
