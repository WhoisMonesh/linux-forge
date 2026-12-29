# [Staging Promotion Blocker] Debezium Connector JSON: map (cdc)

Release automation paused promotion for **Debezium Connector JSON: map (cdc)** (`DA308`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/debezium/map.json`
- **Validation check:** Expects **`cdc-map`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/debezium/map.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.
