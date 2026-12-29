# [Compliance Audit Finding] Kong Declarative Route: cache (kong)

Internal security & reliability review raised finding **AUD-9286** for **Kong Declarative Route: cache (kong)**.

- **Evidence path:** `/etc/kong/routes/cache.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: cache-svc`**.

**Acceptance Criteria:**
- Audit `/etc/kong/routes/cache.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
