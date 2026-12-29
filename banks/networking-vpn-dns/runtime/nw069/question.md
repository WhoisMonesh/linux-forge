# [Compliance Audit Finding] CoreDNS Corefile Block for apex.local

Internal security & reliability review raised finding **AUD-9419** for **CoreDNS Corefile Block for apex.local**.

- **Evidence path:** `/etc/coredns/conf.d/apex.corefile`
- **Control requirement:** Configuration must explicitly enforce **`apex.local:53`**.

**Acceptance Criteria:**
- Audit `/etc/coredns/conf.d/apex.corefile`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
