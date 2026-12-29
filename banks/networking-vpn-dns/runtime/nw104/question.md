# [Compliance Audit Finding] CoreDNS Corefile Block for lens.local

Internal security & reliability review raised finding **AUD-9472** for **CoreDNS Corefile Block for lens.local**.

- **Evidence path:** `/etc/coredns/conf.d/lens.corefile`
- **Control requirement:** Configuration must explicitly enforce **`lens.local:53`**.

**Acceptance Criteria:**
- Audit `/etc/coredns/conf.d/lens.corefile`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
