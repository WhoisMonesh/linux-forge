# [Compliance Audit Finding] Elasticsearch Config: cart (elastic)

Internal security & reliability review raised finding **AUD-6742** for **Elasticsearch Config: cart (elastic)**.

- **Evidence path:** `/etc/elasticsearch/conf.d/cart.yml`
- **Control requirement:** Configuration must explicitly enforce **`network.host: 127.0.0.1`**.

**Acceptance Criteria:**
- Audit `/etc/elasticsearch/conf.d/cart.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
