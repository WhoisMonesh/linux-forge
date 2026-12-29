# [On-Call Handoff] nftables Firewall Table for mercury

Previous on-call escalated **nftables Firewall Table for mercury** (`NW288`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/nftables.d/mercury.nft`
- **Goal:** Ensure **`table inet mercury_filter`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/nftables.d/mercury.nft` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
