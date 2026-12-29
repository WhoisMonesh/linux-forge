# [Compliance Audit Finding] CoreDNS Corefile Block for forge.local

Internal security & reliability review raised finding **AUD-4379** for **CoreDNS Corefile Block for forge.local**.

- **Evidence path:** `/etc/coredns/conf.d/forge.corefile`
- **Control requirement:** Configuration must explicitly enforce **`forge.local:53`**.

**Acceptance Criteria:**
- Audit `/etc/coredns/conf.d/forge.corefile`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
