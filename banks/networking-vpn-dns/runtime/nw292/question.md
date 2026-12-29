# [Compliance Audit Finding] nftables Firewall Table for nimbus

Internal security & reliability review raised finding **AUD-1694** for **nftables Firewall Table for nimbus**.

- **Evidence path:** `/etc/nftables.d/nimbus.nft`
- **Control requirement:** Configuration must explicitly enforce **`table inet nimbus_filter`**.

**Acceptance Criteria:**
- Audit `/etc/nftables.d/nimbus.nft`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
