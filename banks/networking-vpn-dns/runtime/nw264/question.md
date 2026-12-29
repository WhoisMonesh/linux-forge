# [Change Request] nftables Firewall Table for ember

Production change ticket **CR-3836** requires bringing **`nftables Firewall Table for ember`** back into baseline compliance.

- **Target config:** `/etc/nftables.d/ember.nft`
- **Required state:** Must enforce **`table inet ember_filter`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/nftables.d/ember.nft` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
