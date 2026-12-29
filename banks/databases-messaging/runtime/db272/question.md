# [Compliance Audit Finding] Elasticsearch Config: downloads (elastic)

Internal security & reliability review raised finding **AUD-1510** for **Elasticsearch Config: downloads (elastic)**.

- **Evidence path:** `/etc/elasticsearch/conf.d/downloads.yml`
- **Control requirement:** Configuration must explicitly enforce **`network.host: 127.0.0.1`**.

**Acceptance Criteria:**
- Audit `/etc/elasticsearch/conf.d/downloads.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
