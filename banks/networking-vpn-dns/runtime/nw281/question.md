# [Compliance Audit Finding] nftables Firewall Table for lantern

Internal security & reliability review raised finding **AUD-5396** for **nftables Firewall Table for lantern**.

- **Evidence path:** `/etc/nftables.d/lantern.nft`
- **Control requirement:** Configuration must explicitly enforce **`table inet lantern_filter`**.

**Acceptance Criteria:**
- Audit `/etc/nftables.d/lantern.nft`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
