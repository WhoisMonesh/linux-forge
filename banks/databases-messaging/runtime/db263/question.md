# [Compliance Audit Finding] Elasticsearch Config: cdn (elastic)

Internal security & reliability review raised finding **AUD-8672** for **Elasticsearch Config: cdn (elastic)**.

- **Evidence path:** `/etc/elasticsearch/conf.d/cdn.yml`
- **Control requirement:** Configuration must explicitly enforce **`network.host: 127.0.0.1`**.

**Acceptance Criteria:**
- Audit `/etc/elasticsearch/conf.d/cdn.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
