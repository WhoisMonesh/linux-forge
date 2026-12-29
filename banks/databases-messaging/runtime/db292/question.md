# [Compliance Audit Finding] Elasticsearch Config: ingest (elastic)

Internal security & reliability review raised finding **AUD-3764** for **Elasticsearch Config: ingest (elastic)**.

- **Evidence path:** `/etc/elasticsearch/conf.d/ingest.yml`
- **Control requirement:** Configuration must explicitly enforce **`network.host: 127.0.0.1`**.

**Acceptance Criteria:**
- Audit `/etc/elasticsearch/conf.d/ingest.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
