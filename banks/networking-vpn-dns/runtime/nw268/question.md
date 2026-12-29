# [Compliance Audit Finding] nftables Firewall Table for forge

Internal security & reliability review raised finding **AUD-3399** for **nftables Firewall Table for forge**.

- **Evidence path:** `/etc/nftables.d/forge.nft`
- **Control requirement:** Configuration must explicitly enforce **`table inet forge_filter`**.

**Acceptance Criteria:**
- Audit `/etc/nftables.d/forge.nft`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
