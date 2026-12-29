# [Compliance Audit Finding] nftables Firewall Table for fusion

Internal security & reliability review raised finding **AUD-1471** for **nftables Firewall Table for fusion**.

- **Evidence path:** `/etc/nftables.d/fusion.nft`
- **Control requirement:** Configuration must explicitly enforce **`table inet fusion_filter`**.

**Acceptance Criteria:**
- Audit `/etc/nftables.d/fusion.nft`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
