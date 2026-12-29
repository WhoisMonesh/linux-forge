# [Change Request] nftables Firewall Table for atlas

Production change ticket **CR-4549** requires bringing **`nftables Firewall Table for atlas`** back into baseline compliance.

- **Target config:** `/etc/nftables.d/atlas.nft`
- **Required state:** Must enforce **`table inet atlas_filter`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/nftables.d/atlas.nft` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
