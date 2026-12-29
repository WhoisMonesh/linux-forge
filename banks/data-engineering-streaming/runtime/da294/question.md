# [Staging Promotion Blocker] Debezium Connector JSON: gw (cdc)

Release automation paused promotion for **Debezium Connector JSON: gw (cdc)** (`DA294`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/debezium/gw.json`
- **Validation check:** Expects **`cdc-gw`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/debezium/gw.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.
