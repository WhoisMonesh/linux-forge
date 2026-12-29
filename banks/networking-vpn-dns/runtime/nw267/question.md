# [Change Request] nftables Firewall Table for flare

Production change ticket **CR-9404** requires bringing **`nftables Firewall Table for flare`** back into baseline compliance.

- **Target config:** `/etc/nftables.d/flare.nft`
- **Required state:** Must enforce **`table inet flare_filter`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/nftables.d/flare.nft` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
