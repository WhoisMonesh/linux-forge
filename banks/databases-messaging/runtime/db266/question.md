# [Staging Promotion Blocker] Elasticsearch Config: cms (elastic)

Release automation paused promotion for **Elasticsearch Config: cms (elastic)** (`DB266`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/elasticsearch/conf.d/cms.yml`
- **Validation check:** Expects **`network.host: 127.0.0.1`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/elasticsearch/conf.d/cms.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
