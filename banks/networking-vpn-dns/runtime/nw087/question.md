# [Compliance Audit Finding] CoreDNS Corefile Block for flare.local

Internal security & reliability review raised finding **AUD-8792** for **CoreDNS Corefile Block for flare.local**.

- **Evidence path:** `/etc/coredns/conf.d/flare.corefile`
- **Control requirement:** Configuration must explicitly enforce **`flare.local:53`**.

**Acceptance Criteria:**
- Audit `/etc/coredns/conf.d/flare.corefile`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
