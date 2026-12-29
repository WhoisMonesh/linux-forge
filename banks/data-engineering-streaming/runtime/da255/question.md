# [Staging Promotion Blocker] Debezium Connector JSON: auth (cdc)

Release automation paused promotion for **Debezium Connector JSON: auth (cdc)** (`DA255`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/debezium/auth.json`
- **Validation check:** Expects **`cdc-auth`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/debezium/auth.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.
