# [Compliance Audit Finding] nftables Firewall Table for lattice

Internal security & reliability review raised finding **AUD-4028** for **nftables Firewall Table for lattice**.

- **Evidence path:** `/etc/nftables.d/lattice.nft`
- **Control requirement:** Configuration must explicitly enforce **`table inet lattice_filter`**.

**Acceptance Criteria:**
- Audit `/etc/nftables.d/lattice.nft`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
