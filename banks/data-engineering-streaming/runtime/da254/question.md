# [Staging Promotion Blocker] Debezium Connector JSON: arch (cdc)

Release automation paused promotion for **Debezium Connector JSON: arch (cdc)** (`DA254`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/debezium/arch.json`
- **Validation check:** Expects **`cdc-arch`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/debezium/arch.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.
