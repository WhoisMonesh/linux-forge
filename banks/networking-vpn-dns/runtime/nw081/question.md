# [Compliance Audit Finding] CoreDNS Corefile Block for drift.local

Internal security & reliability review raised finding **AUD-9951** for **CoreDNS Corefile Block for drift.local**.

- **Evidence path:** `/etc/coredns/conf.d/drift.corefile`
- **Control requirement:** Configuration must explicitly enforce **`drift.local:53`**.

**Acceptance Criteria:**
- Audit `/etc/coredns/conf.d/drift.corefile`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
