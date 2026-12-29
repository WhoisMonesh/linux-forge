# [Staging Promotion Blocker] Debezium Connector JSON: bak (cdc)

Release automation paused promotion for **Debezium Connector JSON: bak (cdc)** (`DA257`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/debezium/bak.json`
- **Validation check:** Expects **`cdc-bak`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/debezium/bak.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.
