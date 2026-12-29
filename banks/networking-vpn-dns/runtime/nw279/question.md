# [Compliance Audit Finding] nftables Firewall Table for kernel

Internal security & reliability review raised finding **AUD-3607** for **nftables Firewall Table for kernel**.

- **Evidence path:** `/etc/nftables.d/kernel.nft`
- **Control requirement:** Configuration must explicitly enforce **`table inet kernel_filter`**.

**Acceptance Criteria:**
- Audit `/etc/nftables.d/kernel.nft`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
