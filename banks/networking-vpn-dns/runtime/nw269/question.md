# [Compliance Audit Finding] nftables Firewall Table for frost

Internal security & reliability review raised finding **AUD-4981** for **nftables Firewall Table for frost**.

- **Evidence path:** `/etc/nftables.d/frost.nft`
- **Control requirement:** Configuration must explicitly enforce **`table inet frost_filter`**.

**Acceptance Criteria:**
- Audit `/etc/nftables.d/frost.nft`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
