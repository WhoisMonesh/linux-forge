# [Compliance Audit Finding] nftables Firewall Table for theta

Internal security & reliability review raised finding **AUD-6357** for **nftables Firewall Table for theta**.

- **Evidence path:** `/etc/nftables.d/theta.nft`
- **Control requirement:** Configuration must explicitly enforce **`table inet theta_filter`**.

**Acceptance Criteria:**
- Audit `/etc/nftables.d/theta.nft`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
