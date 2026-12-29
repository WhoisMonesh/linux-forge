# [Compliance Audit Finding] nftables Firewall Table for cedar

Internal security & reliability review raised finding **AUD-9668** for **nftables Firewall Table for cedar**.

- **Evidence path:** `/etc/nftables.d/cedar.nft`
- **Control requirement:** Configuration must explicitly enforce **`table inet cedar_filter`**.

**Acceptance Criteria:**
- Audit `/etc/nftables.d/cedar.nft`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
