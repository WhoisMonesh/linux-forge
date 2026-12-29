# [Compliance Audit Finding] CoreDNS Corefile Block for meadow.local

Internal security & reliability review raised finding **AUD-7089** for **CoreDNS Corefile Block for meadow.local**.

- **Evidence path:** `/etc/coredns/conf.d/meadow.corefile`
- **Control requirement:** Configuration must explicitly enforce **`meadow.local:53`**.

**Acceptance Criteria:**
- Audit `/etc/coredns/conf.d/meadow.corefile`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
