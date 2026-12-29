# [Compliance Audit Finding] nftables Firewall Table for meadow

Internal security & reliability review raised finding **AUD-1302** for **nftables Firewall Table for meadow**.

- **Evidence path:** `/etc/nftables.d/meadow.nft`
- **Control requirement:** Configuration must explicitly enforce **`table inet meadow_filter`**.

**Acceptance Criteria:**
- Audit `/etc/nftables.d/meadow.nft`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
