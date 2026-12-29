# [Change Request] nftables Firewall Table for crown

Production change ticket **CR-8852** requires bringing **`nftables Firewall Table for crown`** back into baseline compliance.

- **Target config:** `/etc/nftables.d/crown.nft`
- **Required state:** Must enforce **`table inet crown_filter`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/nftables.d/crown.nft` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
