# [Compliance Audit Finding] CoreDNS Corefile Block for nexus.local

Internal security & reliability review raised finding **AUD-7998** for **CoreDNS Corefile Block for nexus.local**.

- **Evidence path:** `/etc/coredns/conf.d/nexus.corefile`
- **Control requirement:** Configuration must explicitly enforce **`nexus.local:53`**.

**Acceptance Criteria:**
- Audit `/etc/coredns/conf.d/nexus.corefile`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
