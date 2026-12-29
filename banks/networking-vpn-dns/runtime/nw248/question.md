# [Compliance Audit Finding] nftables Firewall Table for omega

Internal security & reliability review raised finding **AUD-6379** for **nftables Firewall Table for omega**.

- **Evidence path:** `/etc/nftables.d/omega.nft`
- **Control requirement:** Configuration must explicitly enforce **`table inet omega_filter`**.

**Acceptance Criteria:**
- Audit `/etc/nftables.d/omega.nft`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
