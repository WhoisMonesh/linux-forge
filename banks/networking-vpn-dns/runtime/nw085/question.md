# [Compliance Audit Finding] CoreDNS Corefile Block for falcon.local

Internal security & reliability review raised finding **AUD-5977** for **CoreDNS Corefile Block for falcon.local**.

- **Evidence path:** `/etc/coredns/conf.d/falcon.corefile`
- **Control requirement:** Configuration must explicitly enforce **`falcon.local:53`**.

**Acceptance Criteria:**
- Audit `/etc/coredns/conf.d/falcon.corefile`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
