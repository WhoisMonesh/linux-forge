# [Compliance Audit Finding] nftables Firewall Table for meteor

Internal security & reliability review raised finding **AUD-6188** for **nftables Firewall Table for meteor**.

- **Evidence path:** `/etc/nftables.d/meteor.nft`
- **Control requirement:** Configuration must explicitly enforce **`table inet meteor_filter`**.

**Acceptance Criteria:**
- Audit `/etc/nftables.d/meteor.nft`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
