# [Compliance Audit Finding] CoreDNS Corefile Block for core.local

Internal security & reliability review raised finding **AUD-8872** for **CoreDNS Corefile Block for core.local**.

- **Evidence path:** `/etc/coredns/conf.d/core.corefile`
- **Control requirement:** Configuration must explicitly enforce **`core.local:53`**.

**Acceptance Criteria:**
- Audit `/etc/coredns/conf.d/core.corefile`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
