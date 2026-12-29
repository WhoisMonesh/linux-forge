# [Compliance Audit Finding] CoreDNS Corefile Block for beacon.local

Internal security & reliability review raised finding **AUD-8528** for **CoreDNS Corefile Block for beacon.local**.

- **Evidence path:** `/etc/coredns/conf.d/beacon.corefile`
- **Control requirement:** Configuration must explicitly enforce **`beacon.local:53`**.

**Acceptance Criteria:**
- Audit `/etc/coredns/conf.d/beacon.corefile`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
