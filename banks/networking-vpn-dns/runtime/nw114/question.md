# [Compliance Audit Finding] CoreDNS Corefile Block for nova.local

Internal security & reliability review raised finding **AUD-4365** for **CoreDNS Corefile Block for nova.local**.

- **Evidence path:** `/etc/coredns/conf.d/nova.corefile`
- **Control requirement:** Configuration must explicitly enforce **`nova.local:53`**.

**Acceptance Criteria:**
- Audit `/etc/coredns/conf.d/nova.corefile`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
