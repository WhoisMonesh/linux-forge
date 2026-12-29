# [Staging Promotion Blocker] Elasticsearch Config: loyalty (elastic)

Release automation paused promotion for **Elasticsearch Config: loyalty (elastic)** (`DB300`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/elasticsearch/conf.d/loyalty.yml`
- **Validation check:** Expects **`network.host: 127.0.0.1`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/elasticsearch/conf.d/loyalty.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
