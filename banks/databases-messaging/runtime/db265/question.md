# [Staging Promotion Blocker] Elasticsearch Config: checkout (elastic)

Release automation paused promotion for **Elasticsearch Config: checkout (elastic)** (`DB265`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/elasticsearch/conf.d/checkout.yml`
- **Validation check:** Expects **`network.host: 127.0.0.1`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/elasticsearch/conf.d/checkout.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
