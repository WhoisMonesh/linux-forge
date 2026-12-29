# [Compliance Audit Finding] nftables Firewall Table for peak

Internal security & reliability review raised finding **AUD-3334** for **nftables Firewall Table for peak**.

- **Evidence path:** `/etc/nftables.d/peak.nft`
- **Control requirement:** Configuration must explicitly enforce **`table inet peak_filter`**.

**Acceptance Criteria:**
- Audit `/etc/nftables.d/peak.nft`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
