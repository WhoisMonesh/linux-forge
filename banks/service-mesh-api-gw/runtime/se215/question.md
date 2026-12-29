# [Compliance Audit Finding] Kong Declarative Route: dns (kong)

Internal security & reliability review raised finding **AUD-5160** for **Kong Declarative Route: dns (kong)**.

- **Evidence path:** `/etc/kong/routes/dns.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: dns-svc`**.

**Acceptance Criteria:**
- Audit `/etc/kong/routes/dns.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
