# [Compliance Audit Finding] nftables Firewall Table for granite

Internal security & reliability review raised finding **AUD-7476** for **nftables Firewall Table for granite**.

- **Evidence path:** `/etc/nftables.d/granite.nft`
- **Control requirement:** Configuration must explicitly enforce **`table inet granite_filter`**.

**Acceptance Criteria:**
- Audit `/etc/nftables.d/granite.nft`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
