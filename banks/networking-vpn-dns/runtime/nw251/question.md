# [Compliance Audit Finding] nftables Firewall Table for beacon

Internal security & reliability review raised finding **AUD-7853** for **nftables Firewall Table for beacon**.

- **Evidence path:** `/etc/nftables.d/beacon.nft`
- **Control requirement:** Configuration must explicitly enforce **`table inet beacon_filter`**.

**Acceptance Criteria:**
- Audit `/etc/nftables.d/beacon.nft`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
