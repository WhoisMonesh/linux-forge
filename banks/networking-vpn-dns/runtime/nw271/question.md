# [Compliance Audit Finding] nftables Firewall Table for glide

Internal security & reliability review raised finding **AUD-2593** for **nftables Firewall Table for glide**.

- **Evidence path:** `/etc/nftables.d/glide.nft`
- **Control requirement:** Configuration must explicitly enforce **`table inet glide_filter`**.

**Acceptance Criteria:**
- Audit `/etc/nftables.d/glide.nft`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
