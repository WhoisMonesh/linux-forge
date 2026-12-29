# [Compliance Audit Finding] Elasticsearch Config: hr (elastic)

Internal security & reliability review raised finding **AUD-2060** for **Elasticsearch Config: hr (elastic)**.

- **Evidence path:** `/etc/elasticsearch/conf.d/hr.yml`
- **Control requirement:** Configuration must explicitly enforce **`network.host: 127.0.0.1`**.

**Acceptance Criteria:**
- Audit `/etc/elasticsearch/conf.d/hr.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
