# [Change Request] nftables Firewall Table for horizon

Production change ticket **CR-4069** requires bringing **`nftables Firewall Table for horizon`** back into baseline compliance.

- **Target config:** `/etc/nftables.d/horizon.nft`
- **Required state:** Must enforce **`table inet horizon_filter`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/nftables.d/horizon.nft` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
