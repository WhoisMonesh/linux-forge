# [Change Request] nftables Firewall Table for oasis

Production change ticket **CR-6259** requires bringing **`nftables Firewall Table for oasis`** back into baseline compliance.

- **Target config:** `/etc/nftables.d/oasis.nft`
- **Required state:** Must enforce **`table inet oasis_filter`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/nftables.d/oasis.nft` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
