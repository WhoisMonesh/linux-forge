# [Compliance Audit Finding] CoreDNS Corefile Block for edge.local

Internal security & reliability review raised finding **AUD-9891** for **CoreDNS Corefile Block for edge.local**.

- **Evidence path:** `/etc/coredns/conf.d/edge.corefile`
- **Control requirement:** Configuration must explicitly enforce **`edge.local:53`**.

**Acceptance Criteria:**
- Audit `/etc/coredns/conf.d/edge.corefile`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
