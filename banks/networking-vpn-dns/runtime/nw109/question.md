# [Compliance Audit Finding] CoreDNS Corefile Block for mesh.local

Internal security & reliability review raised finding **AUD-5258** for **CoreDNS Corefile Block for mesh.local**.

- **Evidence path:** `/etc/coredns/conf.d/mesh.corefile`
- **Control requirement:** Configuration must explicitly enforce **`mesh.local:53`**.

**Acceptance Criteria:**
- Audit `/etc/coredns/conf.d/mesh.corefile`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
