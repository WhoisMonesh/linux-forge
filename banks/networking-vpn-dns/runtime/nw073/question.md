# [Compliance Audit Finding] CoreDNS Corefile Block for carbon.local

Internal security & reliability review raised finding **AUD-7744** for **CoreDNS Corefile Block for carbon.local**.

- **Evidence path:** `/etc/coredns/conf.d/carbon.corefile`
- **Control requirement:** Configuration must explicitly enforce **`carbon.local:53`**.

**Acceptance Criteria:**
- Audit `/etc/coredns/conf.d/carbon.corefile`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
