# [Compliance Audit Finding] nftables Firewall Table for cobalt

Internal security & reliability review raised finding **AUD-6624** for **nftables Firewall Table for cobalt**.

- **Evidence path:** `/etc/nftables.d/cobalt.nft`
- **Control requirement:** Configuration must explicitly enforce **`table inet cobalt_filter`**.

**Acceptance Criteria:**
- Audit `/etc/nftables.d/cobalt.nft`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
