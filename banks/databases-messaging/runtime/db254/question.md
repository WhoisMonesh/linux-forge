# [Compliance Audit Finding] Elasticsearch Config: api (elastic)

Internal security & reliability review raised finding **AUD-3985** for **Elasticsearch Config: api (elastic)**.

- **Evidence path:** `/etc/elasticsearch/conf.d/api.yml`
- **Control requirement:** Configuration must explicitly enforce **`network.host: 127.0.0.1`**.

**Acceptance Criteria:**
- Audit `/etc/elasticsearch/conf.d/api.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
